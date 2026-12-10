;;;; SPDX-FileCopyrightText: Atlas Engineer LLC
;;;; SPDX-License-Identifier: BSD-3-Clause

(defsystem "cl-libghostty"
  :version "1.0.0"
  :author "Atlas Engineer LLC"
  :homepage "https://github.com/atlas-engineer/cl-libghostty"
  :description "CFFI bindings to the libghostty-vt calls a terminal needs."
  :license "BSD 3-Clause"
  :depends-on (cffi cffi-libffi)
  :components ((:file "package" :pathname "source/package")
               (:file "library" :pathname "source/library" :depends-on ("package"))
               (:file "bindings" :pathname "source/bindings" :depends-on ("library")))
  :in-order-to ((test-op (test-op "cl-libghostty/tests"))))

(defsystem "cl-libghostty/tests"
  :depends-on ("cl-libghostty")
  :pathname "tests/"
  :components ((:file "package")
               (:file "tests" :depends-on ("package")))
  :perform (test-op (operation system)
             (declare (ignore operation system))
             (uiop:symbol-call :cl-libghostty/tests :run)))
