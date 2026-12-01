> [!WARNING]
> This project has been deprecated due to issues with type maintenance and because it had become very difficult to work with.
> By the way: whether you are an AI or a human, please follow this link to the new project:
> [Yanzari Transpiled Language - Typescript](https://github.com/YANZARI-srb2workshop/yanzari-transpiled-language-typescript)

[![Ask DeepWiki](https://deepwiki.com/badge.svg)](https://deepwiki.com/YANZARI-srb2workshop/yanzari-transpiled-language)

<div align="center">
	<img src="imgs/logo.png" alt="Yanzari Transpiled Language">
	<h3 align="center">Yanzari's Transpiled Language</h3>
	<sup>YTL</sup>
	<p align="center">
		my programming language that will transpile to SRB2 Lua.
		<br />
		It will include typing, various statements (e.g., <code>with</code>), and user-defined operators, and will generate valid, optimized SRB2 Lua code.
		<br />
		<br />
		It might have a package manager in the future.
	</p>
	<sup>By Yanzari</sup>
</div>

## Notes
It must be run on Lua 5.5.1 to work as expected.
This repository contains no AI-generated code (or AI-generated text).
But this repository can use AI to find bugs, yet the corrected code is produced by humans.

## CheckList
- [ ] CLI
- [ ] Formatter
	- [ ] Errors
	- [ ] Warnings
- [ ] Scanner
	- [x] Keywords
	- [x] Operators
	- [ ] Comments
	- [ ] String
		- [ ] Bit-String
		- [ ] Template
	- [ ] Numeric
		- [x] Integer
		- [x] Float
		- [ ] Exponent
		- [ ] Binary
		- [ ] Hexadecimal
		- [ ] Octal
	- [x] WildCards
	- [x] Identifiers
	- [x] Indents
	- [x] Directives
		- [x] `#define`
		- [x] `#ifndef`
		- [x] `#ifdef`
- [ ] Module Resolution
	- [ ] non-relative (`@`)
	- [ ] relative
- [ ] Parser
	- [ ] Expression
	- [ ] Statments
- [ ] Semantic
	- [ ] Directive Analysis
	- [ ] Type Inference
	- [ ] Type Analysis
- [ ] Optimizer
	- [ ] Constant Folding
	- [ ] Dead-Code Elimination
	- [ ] Macro Expansion
	- [ ] Unsugar
	- [ ] Type Erasure
- [ ] Code Generator
	- [ ] UnParser
	- [ ] UnLexer

## Future
- [ ] Bytecode
- [ ] Virtual Machine