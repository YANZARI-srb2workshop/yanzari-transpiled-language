-- Scanner's Rules
--- Long String
--- 
--- 
--- This module handles short comment rules.
--> By Yanzari

-- Module that handles Scanner Rules
local Rules = require('src.Scanner.utils.scanning.rules')

-- Module that handles Scanner Tokens
local Token = require('src.Scanner.utils.token')

-- Module that handles Scanner Enums
local Enum = require('src.Scanner.utils.enum')

-- the value for the String category found in the enum.
local String = Enum.TokenKinds:getvalue('String')

-- the value for the size category that represents large
local Long = Enum.CommentSize:getvalue('Long')

-- the value that represents the slash character.
local Slash = require('src.Scanner.rules.literal.string.short').exportable.Slash -- \

-- Escape sequences
---
--- If the value is a byte,<br/>
--- use the value directly.
--- 
--- if the value is a function<br/>
--- execute the function to apply the characters.
--- 
--- if the key is a byte<br/>
--- use it directly for the check.
--- 
--- if the key is "number",<br/>
--- use any numeric digit.
---@type table<byte|"number",byte|fun(self: Scanner,text: byte[]): nil>
local Escape_sequences = require('src.Scanner.rules.literal.string.short').exportable.Escape_sequences

-- Check if there are 3 quotation marks/double quotes in the text.
---@type fun(scanner: Scanner, symbol: (34|39)?): boolean
local function startQuotes(scanner,symbol)
	local curChar = scanner.cursor.current
	local nextChar = scanner.cursor.next
	local nextestChar = scanner.cursor:getCharacter(0,2)

	if symbol~=nil then
		assert(symbol==34 or symbol==39,"symbol must be 34 or 39")
		----------------------------------------------------------
		
		if scanner.cursor:matchAChar(curChar,symbol) -- "|'
		and scanner.cursor:matchAChar(nextChar,symbol) -- "|'
		and scanner.cursor:matchAChar(nextestChar,symbol) -- "|'
		then
			return true
		end
		return false
	end

	if scanner.cursor:matchAChar(curChar,34) -- "
	and scanner.cursor:matchAChar(nextChar,34) -- "
	and scanner.cursor:matchAChar(nextestChar,34) -- "
	then
		return true
	end
	if scanner.cursor:matchAChar(curChar,39) -- '
	and scanner.cursor:matchAChar(nextChar,39) -- '
	and scanner.cursor:matchAChar(nextestChar,39) -- '
	then
		return true
	end
	return false
end

-- Export
return Rules.new({
	enter=function(self)
		if startQuotes(self) then
			return true
		end
		return false
	end,
	loop=function(self)
		local Start = self.cursor:newSpan()
		---@type 34|39
		local symbol = self.cursor:getCurrentCharacter()
		self:insertChar()
		self.cursor:advance()
		self:insertChar()
		self.cursor:advance()
		self:insertChar()
		self.cursor:advance()
		local text = {[1]={}}
		while true do
			if self.cursor:isEOF() then
				self.errors:emit({
					text='Unfinished Long String.',
					location={
						start=Start,
						['end']=self.cursor:newSpan()
					}
				})
				break
			end
			if self.cursor:isEOL() then
				text[#text+1] = {}
				self.cursor:advance()
				goto continue
			end
			local line = text[#text]
			local curchar = self.cursor:getCurrentCharacter()
			if curchar==Slash then
				local nextchar = self.cursor:getNextCharacter()
				local escapechar
				if self.cursor:matchRangeAChar(nextchar,48,57) then
					escapechar = Escape_sequences.number
				else
					escapechar = Escape_sequences[nextchar]
				end
				if type(escapechar)=="number" then
					self:insertChar()
					self.cursor:advance()
					self:insertChar()
					line[#line+1] = escapechar
					self.cursor:advance()
				elseif type(escapechar)=="function" then
					self:insertChar()
					self.cursor:advance()
					escapechar(self,text)
				else
					local Position = self.cursor:newSpan()
					self.errors:emit({
						text='Invalid Escape Sequence.',
						location={
							start=Position,
							['end']=Position
						}
					})
					self:insertChar()
					self.cursor:advance()
				end
			elseif startQuotes(self,symbol) then
				self:insertChar()
				self.cursor:advance()
				self:insertChar()
				self.cursor:advance()
				self:insertChar()
				self.cursor:advance()
				break
			else
				self:insertChar(curchar)
				line[#line+1] = curchar
				self.cursor:advance()
			end
		    ::continue::
		end
		local End = self.cursor:newSpan()
		return Token.new({
			kind={
				category=String,
				size=Long
			},
			location={
				start=Start,
				["end"]=End
			},
			token=self.token,
			extra={
				text=text
			}
		})
	end,
	exportable={}
})