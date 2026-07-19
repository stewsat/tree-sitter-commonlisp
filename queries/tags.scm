; Copyright (c) Stewsat
; Author: Yassin Achengli Benmouais
; SPDX-License-Identifier: BSD

; Document symbols for Common Lisp

; defun / defmacro / defmethod function definitions
((list
  (symbol) @_keyword
  (symbol) @name)
  (#match? @_keyword "^(defun|defmacro|defmethod|defgeneric|defun\\*|defmfun|defmspec)$"))
  @definition.function

; defvar / defparameter / defconstant variable definitions
((list
  (symbol) @_keyword
  (symbol) @name)
  (#match? @_keyword "^(defvar|defparameter|defconstant|defmvar)$"))
  @definition.variable

; defclass class definition
((list
  (symbol) @_keyword
  (symbol) @name)
  (#eq? @_keyword "defclass"))
  @definition.class

; defstruct struct definition
((list
  (symbol) @_keyword
  (symbol) @name)
  (#eq? @_keyword "defstruct"))
  @definition.struct

; defpackage package definition
((list
  (symbol) @_keyword
  (symbol) @name)
  (#eq? @_keyword "defpackage"))
  @definition.namespace

; in-package (module declaration)
((list
  (symbol) @_keyword
  (symbol) @name)
  (#eq? @_keyword "in-package"))
  @definition.namespace

; deftype type definition
((list
  (symbol) @_keyword
  (symbol) @name)
  (#eq? @_keyword "deftype"))
  @definition.type

; define-condition condition definition
((list
  (symbol) @_keyword
  (symbol) @name)
  (#eq? @_keyword "define-condition"))
  @definition.class
