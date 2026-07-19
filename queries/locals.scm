; Copyright (c) Stewsat
; Author: Yassin Achengli Benmouais
; SPDX-License-Identifier: BSD

; Scopes for Common Lisp

; Lists with let/lambda/etc create scopes
((list) @scope
  (#match? @scope "^(let|let\\*|lambda|flet|labels|macrolet|symbol-macrolet|destructuring-bind|multiple-value-bind|loop|do|do\\*|dotimes|dolist|block|tagbody|with-open-file|with-open-stream|with-input-from-string|with-output-to-string|with-standard-io-syntax|prog|prog\\*|handler-case|handler-bind|catch|unwind-protect)$")
  )

; Definitions

; defun / defmacro parameter capture
((list
  (symbol) @_keyword
  (symbol) @definition.function
  (list
    (symbol) @definition.parameter))
  (#match? @_keyword "^(defun|defmacro|defmethod|defgeneric|defun*|defmfun|defmspec)$"))

; defvar / defparameter variable definition
((list
  (symbol) @_keyword
  (symbol) @definition.variable)
  (#match? @_keyword "^(defvar|defparameter|defconstant|defmvar)$"))

; let / let* variable definitions
((list
  (symbol) @_keyword
  (list
    (list
      (symbol) @definition.variable))
  )
  (#eq? @_keyword "let"))

((list
  (symbol) @_keyword
  (list
    (list
      (symbol) @definition.variable))
  )
  (#eq? @_keyword "let*"))

; lambda parameters
((list
  (symbol) @_keyword
  (list
    (symbol) @definition.parameter))
  (#eq? @_keyword "lambda"))

; Variable references
(symbol) @reference
