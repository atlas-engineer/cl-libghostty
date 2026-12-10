;;;; SPDX-FileCopyrightText: Atlas Engineer LLC
;;;; SPDX-License-Identifier: BSD-3-Clause

(in-package :cl-libghostty/tests)

(defun octets (text)
  (map '(vector (unsigned-byte 8)) #'char-code text))

(defun fail (datum &rest arguments)
  (error "cl-libghostty test failed: ~?" datum arguments))

(defun row-string (state row cells iterator)
  (cl-libghostty:row-iterator-load state iterator)
  (loop for y = (cl-libghostty:row-next-dirty iterator)
        while y
        when (= y row)
          do (cl-libghostty:row-cells-load iterator cells)
             (return
               (with-output-to-string (stream)
                 (loop while (cl-libghostty:cell-next cells)
                       do (write-string (cl-libghostty:cell-text cells) stream))))))

(defun test-screen ()
  (let ((terminal (cl-libghostty:terminal-new 80 24))
        (state (cl-libghostty:render-state-new))
        (iterator (cl-libghostty:row-iterator-new))
        (cells (cl-libghostty:row-cells-new)))
    (unwind-protect
         (progn
           (cl-libghostty:terminal-write terminal (octets "Hello"))
           (let ((dirty (cl-libghostty:render-state-update state terminal)))
             (unless (member dirty '(:partial :full))
               (fail "expected a screen update, got ~a." dirty)))
           (let ((text (row-string state 0 cells iterator)))
             (unless (and text (search "Hello" text))
               (fail "row 0 was ~s." text)))
           (cl-libghostty:terminal-write
            terminal
            (octets (format nil "~C]0;nyxt~C" #\escape #\bel)))
           (unless (string= "nyxt" (cl-libghostty:terminal-title terminal))
             (fail "title was ~s." (cl-libghostty:terminal-title terminal))))
      (cl-libghostty:row-cells-free cells)
      (cl-libghostty:row-iterator-free iterator)
      (cl-libghostty:render-state-free state)
      (cl-libghostty:terminal-free terminal))))

(defun test-key ()
  (let ((encoder (cl-libghostty:key-encoder-new))
        (event (cl-libghostty:key-event-new)))
    (unwind-protect
         (progn
           (cl-libghostty:key-event-set-action event :press)
           (cl-libghostty:key-event-set-key event :c)
           (cl-libghostty:key-event-set-mods event cl-libghostty:+mod-ctrl+)
           (cl-libghostty:key-event-set-codepoint event (char-code #\c))
           (cl-libghostty:key-event-set-text event "c")
           (let ((encoded (cl-libghostty:encode-key encoder event)))
             (unless (and (= 1 (length encoded)) (= 3 (aref encoded 0)))
               (fail "C-c encoded to ~s." encoded))))
      (cl-libghostty:key-event-free event)
      (cl-libghostty:key-encoder-free encoder))))

(defun viewport-line (state row cells iterator)
  (cl-libghostty:row-iterator-load state iterator)
  (loop while (cl-libghostty:row-next iterator)
        when (= row (cl-libghostty:row-viewport-y iterator))
          do (cl-libghostty:row-cells-load iterator cells)
             (return
               (with-output-to-string (stream)
                 (loop while (cl-libghostty:cell-next cells)
                       do (write-string (cl-libghostty:cell-text cells) stream))))))

(defun test-scroll ()
  (let ((terminal (cl-libghostty:terminal-new 8 4))
        (state (cl-libghostty:render-state-new))
        (iterator (cl-libghostty:row-iterator-new))
        (cells (cl-libghostty:row-cells-new)))
    (unwind-protect
         (progn
           (cl-libghostty:set-scrollback terminal :lines 100 :bytes (* 1024 1024))
           (cl-libghostty:terminal-write
            terminal
            (octets (format nil "AAA~C~CBBB~C~CCCC~C~CDDD~C~CEEE~C~CFFF~C~%"
                            #\return #\linefeed #\return #\linefeed
                            #\return #\linefeed #\return #\linefeed
                            #\return #\linefeed #\return)))
           (cl-libghostty:render-state-update state terminal)
           (let ((top (viewport-line state 0 cells iterator)))
             (unless (and top (search "DDD" top))
               (fail "viewport top before scrolling was ~s." top)))
           (cl-libghostty:scroll-viewport terminal -2)
           (cl-libghostty:render-state-update state terminal)
           (let ((top (viewport-line state 0 cells iterator)))
             (unless (and top (search "BBB" top))
               (fail "viewport top after scrolling up was ~s." top)))
           (cl-libghostty:scroll-to-bottom terminal)
           (cl-libghostty:render-state-update state terminal)
           (let ((top (viewport-line state 0 cells iterator)))
             (unless (and top (search "DDD" top))
               (fail "viewport top after scrolling to the bottom was ~s." top))))
      (cl-libghostty:row-cells-free cells)
      (cl-libghostty:row-iterator-free iterator)
      (cl-libghostty:render-state-free state)
      (cl-libghostty:terminal-free terminal))))

(defun test-paste ()
  (let* ((text (octets (format nil "one~%two")))
         (plain (cl-libghostty:paste-encode text))
         (bracketed (cl-libghostty:paste-encode text :bracketed t)))
    (unless (cl-libghostty:paste-safe-p (octets "one"))
      (fail "plain text was reported unsafe."))
    (when (cl-libghostty:paste-safe-p text)
      (fail "a newline was reported safe."))
    (unless (equalp plain (octets (format nil "one~Ctwo" #\Return)))
      (fail "paste encoded to ~s." plain))
    (unless (and (search (octets (format nil "~C[200~~" #\escape)) bracketed)
                 (search (octets (format nil "~C[201~~" #\escape)) bracketed))
      (fail "bracketed paste encoded to ~s." bracketed))))

(defun run ()
  "Run the libghostty-vt tests.
The suite returns without running them when the shared library is not installed."
  (handler-case (cl-libghostty:load-library)
    (error (condition)
      (format t "cl-libghostty tests skipped: ~a~%" condition)
      (return-from run nil)))
  (test-screen)
  (test-key)
  (test-paste)
  (test-scroll)
  t)
