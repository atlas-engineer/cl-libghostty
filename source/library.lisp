;;;; SPDX-FileCopyrightText: Atlas Engineer LLC
;;;; SPDX-License-Identifier: BSD-3-Clause

(in-package :cl-libghostty)

(define-condition ghostty-error (error)
  ((result :initarg :result :reader ghostty-error-result))
  (:report (lambda (condition stream)
             (format stream "libghostty-vt returned ~a."
                     (ghostty-error-result condition))))
  (:documentation "Signaled when a libghostty-vt call fails.
`ghostty-error-result' is the `result' keyword. `:no-value' and
`:out-of-space' are ordinary results and do not signal this."))

(cffi:defctype size-t
  #.(if (= 8 (cffi:foreign-type-size :pointer)) :uint64 :uint32))

(cffi:defcenum result
  (:success 0)
  (:out-of-memory -1)
  (:invalid-value -2)
  (:out-of-space -3)
  (:no-value -4)
  (:io-error -5)
  (:limit-exceeded -6)
  (:rejected -7)
  (:unsupported -8))

(defun check (result)
  "Signal `ghostty-error' unless RESULT is `:success', `:no-value', or `:out-of-space'.
Return RESULT."
  (case result
    ((:success :no-value :out-of-space) result)
    (t (error 'ghostty-error :result result))))

(cffi:define-foreign-library libghostty-vt
  (:darwin "libghostty-vt.1.dylib")
  (:unix (:or "libghostty-vt.so.1" "libghostty-vt.so"))
  (t (:default "libghostty-vt")))

(defvar *library* nil
  "The loaded libghostty-vt, or NIL before `load-library'.")

(defun library-filename ()
  "Shared-library file name for this operating system."
  #+darwin "libghostty-vt.1.dylib"
  #-darwin "libghostty-vt.so.1")

(defun bundled-library-pathname ()
  "Path of the library built next to the system definition."
  (asdf:system-relative-pathname :cl-libghostty (library-filename)))

(defun locate-library ()
  "Return the shared library to load.
LIBGHOSTTY_VT names the file when set. Otherwise the library built next to
this system is used."
  (let ((override (uiop:getenv "LIBGHOSTTY_VT")))
    (if (and override (plusp (length override)))
        override
        (uiop:native-namestring (bundled-library-pathname)))))

(defun load-library (&optional path)
  "Load libghostty-vt and return the foreign library.
PATH names the shared library when supplied. Otherwise `locate-library'
chooses it. A later call returns the library already loaded."
  (unless *library*
    (setf *library* (cffi:load-foreign-library (or path (locate-library)))))
  *library*)
