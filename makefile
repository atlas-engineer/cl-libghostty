# SPDX-FileCopyrightText: Atlas Engineer LLC
# SPDX-License-Identifier: BSD-3-Clause

SHELL = /bin/sh

LISP ?= sbcl
LISP_FLAGS ?= --no-userinit --non-interactive
OCICL_RUNTIME ?= $(HOME)/.local/share/ocicl/ocicl-runtime.lisp

makefile_dir := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))

.PHONY: lib check

lib:
	sh "$(makefile_dir)libghostty.sh"

check:
	$(LISP) $(LISP_FLAGS) \
		--eval '(require "asdf")' \
		--eval '(load "$(OCICL_RUNTIME)")' \
		--eval '(setf ocicl-runtime:*download* nil)' \
		--eval '(asdf:load-asd "$(makefile_dir)cl-libghostty.asd")' \
		--eval '(asdf:test-system :cl-libghostty)' \
		--eval '(uiop:quit 0)'
