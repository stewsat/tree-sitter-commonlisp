; Copyright (c) Stewsat
; Author: Yassin Achengli Benmouais
; SPDX-License-Identifier: BSD

; Syntax highlighting for Common Lisp

; Comments
(comment) @comment
(block_comment) @comment

; Strings
(string) @string

; Characters
(character) @constant.character

; Numbers
(number) @number

; Keywords (keyword symbols, :keyword)
(keyword) @keyword

; Symbols - general fallback
(symbol) @variable

; Special symbols: t and nil
((symbol) @constant.builtin
  (#match? @constant.builtin "^(t|nil|T|NIL)$"))

; Package-qualified symbols
((symbol) @module
  (#match? @module "^[^:]+:"))

; Quote operators
(quoted_form "'" @operator)

(backquoted_form "`" @operator)

(unquoted_form "," @operator)

(splicing_form ",@" @operator)

; Function reference
(function_form "#'" @operator)

; Reader macros
(reader_macro) @function.macro

; Read-time evaluation
(readtime_eval "#." @operator)

; Feature conditionals
(readtime_conditional
  "#+" @conditional)
(readtime_conditional
  "#-" @conditional)

; Uninterned symbols
(uninterned_symbol "#:" @operator)

; Vectors and bit-vectors
(vector) @constructor
(bit_vector) @constant.builtin

; Lists - function calls and special forms
; Highlight the first symbol in a list as a function call
(list
  (symbol) @function)

; Known special forms / macros as keywords
((list
  (symbol) @keyword)
  (#match? @keyword "^(defun|defmacro|defmethod|defgeneric|defvar|defparameter|defconstant|defclass|defstruct|defpackage|defun*|defmfun|defmspec|defmvar|deftype|define-condition|define-symbol-macro|define-compiler-macro)$"))

((list
  (symbol) @include)
  (#match? @include "^(import|export|use-package|import-from|in-package|require|provide|load)$"))

((list
  (symbol) @conditional)
  (#match? @conditional "^(if|when|unless|cond|case|ecase|ccase|typecase|etypecase|ctypecase|and|or)$"))

((list
  (symbol) @repeat)
  (#match? @repeat "^(loop|do|do*|dotimes|dolist|while|until)$"))

((list
  (symbol) @keyword.function)
  (#match? @keyword.function "^(lambda|flet|labels|macrolet|symbol-macrolet)$"))

((list
  (symbol) @keyword)
  (#match? @keyword "^(let|let\\*|progn|prog1|prog2|block|return-from|tagbody|go|multiple-value-bind|multiple-value-list|multiple-value-call|multiple-value-prog1|unwind-protect|catch|throw|handler-case|handler-bind|ignore-errors|declare|the|locally|with-open-file|with-open-stream|with-input-from-string|with-output-to-string|with-standard-io-syntax)$"))
