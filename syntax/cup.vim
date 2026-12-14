" Vim syntax file
" Language:         CUP (Java CUP parser generator)
" Maintainer:       Jon Siddle <jon@trapdoor.org>
" Last Change:      2007 Mar 21
" Adapted from the jflex syntax file by Gerwin Klein
"
" Copyright (C) 2007 Jon Siddle <jon@trapdoor.org>
" Copyright (C) 1998-2005 Gerwin Klein <lsf@jflex.de> (original jflex.vim)
" SPDX-License-Identifier: GPL-2.0-only
"
" This file is part of vim-javacup, a modified version of
" https://github.com/vim-scripts/cup.vim (commit 7450f7e0745eec5c16755770706aea30abb4e0ab).
" Modified on 2026-12-14 by the vim-javacup fork. The changes are listed in
" README.md. This fork was produced with AI assistance; see README.md.
"
" Neovim patch: the original `syn region cupStart start="" end=""` is invalid
" in Neovim (E475). It is replaced with a whole-file region below.

" Quit when a syntax file was already loaded
if exists("b:current_syntax")
  finish
endif

" Include Java syntax for embedded Java code (actions, parser code, etc.)
runtime! syntax/java.vim
unlet! b:current_syntax

" Java defines `package` as a keyword with higher priority than the zero-width
" start of cupStart. Remove that keyword so the CUP container can start; cupDef
" highlights package/import declarations for CUP files.
silent! syn clear javaExternal
syn match javaExternal "\<import\>\%(\s\+static\>\)\="
syn keyword javaExternal native

syn cluster cupOptions contains=cupDef,cupClass,cupTerm,cupNonTerm,cupNonTermDef,cupVarLabel,cupOperator,cupCodeInclude,cupComment,cupActionCode

" Whole-file container. The upstream file used empty start/end patterns, which
" Neovim rejects with E475.
syn region cupStart start="\%^" end="\%$" contains=@cupOptions

syn match cupTerm "\<[A-Z]\+\>" contained
syn match cupNonTerm "\<[a-z]\+\>" contained
syn match cupNonTermDef "^[a-z]\+\>" contained
syn match cupClass "\<[A-Z][a-z]\+\>" contained

syn match cupDef "^package.*$" contained
syn match cupDef "^import.*$" contained
syn match cupDef "^precedence left" contained
syn match cupDef "^precedence right" contained
syn match cupDef "^precedence nonassoc" contained
syn match cupDef "^terminal" contained
syn match cupDef "^non terminal" contained
syn match cupDef "^start with" contained

syn region cupVarLabel matchgroup=cupVarLabelMark start=":" end="\s" contains=cupVar contained
syn match cupVar "[a-z]\+\>" contained

syn match cupOperator "::=" contained
syn match cupOperator "%prec" contained

syn region cupCodeInclude matchgroup=cupCodeIncludeMark start="^parser code {:" end=":}" contains=@javaTop contained
syn region cupCodeInclude matchgroup=cupCodeIncludeMark start="^action code {:" end=":}" contains=@javaTop contained
syn region cupCodeInclude matchgroup=cupCodeIncludeMark start="^init code {:" end=":}" contains=@javaTop contained
syn region cupCodeInclude matchgroup=cupCodeIncludeMark start="^init with {:" end=":}" contains=@javaTop contained
syn region cupCodeInclude matchgroup=cupCodeIncludeMark start="^scan with {:" end=":}" contains=@javaTop contained

" take out comments
syn match cupComment "//.*" contained
syn region cupComment start="/\*" end="\*/" contained contains=cupComment

" action code (with Java highlighting inside)
syn region cupActionCode matchgroup=Delimiter start="{:" end=":}" contained contains=@javaTop,cupJavaBraces

" keep braces in actions balanced
syn region cupJavaBraces start="{" end="}" contained contains=@javaTop,cupJavaBraces

" syncing
" cupStart spans the whole file, so syntax must be parsed from the start.
syn sync clear
syn sync fromstart

" highlighting
hi def link cupOption      Special
hi def link cupMacroIdent  Ident
hi def link cupOptionError Error
hi def link cupComment     Comment
hi def link cupOperator    Operator
hi def link cupRuleStates  Special
hi def link cupDef         Keyword
hi def link cupTerm        Macro
hi def link cupNonTermDef  Typedef
hi def link cupNonTerm     Function
hi def link cupVar         Label
hi def link cupClass       Type
hi def link cupCodeIncludeMark Delimiter

let b:current_syntax = "cup"
