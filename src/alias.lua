-- Alias
---
--- This module creates some aliases but does not export anything.
--> By Yanzari

-- a byte of a string.
---@alias byte number

-- a enum value.
---@alias enum_value number

-- a error code.
---@alias error_code number

-- a error message.
---@alias error string

-- context shared by multiple instances.
---@alias context_shared<T> {Source: SourceCode, Context: T}

-- It means nothing.
---@alias null nil

-- Export
return nil