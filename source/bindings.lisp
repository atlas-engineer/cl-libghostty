;;;; SPDX-FileCopyrightText: Atlas Engineer LLC
;;;; SPDX-License-Identifier: BSD-3-Clause

(in-package :cl-libghostty)

(cffi:defcstruct color
  (r :uint8)
  (g :uint8)
  (b :uint8))

(cffi:defcstruct ghostty-string
  (:ptr :pointer)
  (:len size-t))

(cffi:defcstruct ghostty-buffer
  (ptr :pointer)
  (cap size-t)
  (len size-t))

(cffi:defcstruct style
  (fg-tag :uint8)
  (fg-r :uint8)
  (fg-g :uint8)
  (fg-b :uint8)
  (bg-tag :uint8)
  (bg-r :uint8)
  (bg-g :uint8)
  (bg-b :uint8)
  (underline-tag :uint8)
  (underline-r :uint8)
  (underline-g :uint8)
  (underline-b :uint8)
  (flags :uint16)
  (reserved :uint16))

(defconstant +mod-shift+ 1)
(defconstant +mod-ctrl+ 2)
(defconstant +mod-alt+ 4)
(defconstant +mod-super+ 8)
(defconstant +mod-caps-lock+ 16)
(defconstant +mod-num-lock+ 32)

(defconstant +style-bold+ 1)
(defconstant +style-italic+ 2)
(defconstant +style-faint+ 4)
(defconstant +style-blink+ 8)
(defconstant +style-inverse+ 16)
(defconstant +style-invisible+ 32)
(defconstant +style-strikethrough+ 64)
(defconstant +style-overline+ 128)
(defconstant +style-underline-shift+ 8)
(defconstant +style-underline-mask+ #x700)

(cffi:defcenum key
  (:unidentified 0)
  (:backquote 1)
  (:backslash 2)
  (:bracket-left 3)
  (:bracket-right 4)
  (:comma 5)
  (:digit-0 6)
  (:digit-1 7)
  (:digit-2 8)
  (:digit-3 9)
  (:digit-4 10)
  (:digit-5 11)
  (:digit-6 12)
  (:digit-7 13)
  (:digit-8 14)
  (:digit-9 15)
  (:equal 16)
  (:a 20)
  (:b 21)
  (:c 22)
  (:d 23)
  (:e 24)
  (:f 25)
  (:g 26)
  (:h 27)
  (:i 28)
  (:j 29)
  (:k 30)
  (:l 31)
  (:m 32)
  (:n 33)
  (:o 34)
  (:p 35)
  (:q 36)
  (:r 37)
  (:s 38)
  (:t 39)
  (:u 40)
  (:v 41)
  (:w 42)
  (:x 43)
  (:y 44)
  (:z 45)
  (:minus 46)
  (:period 47)
  (:quote 48)
  (:semicolon 49)
  (:slash 50)
  (:backspace 53)
  (:enter 58)
  (:space 63)
  (:tab 64)
  (:delete 68)
  (:end 69)
  (:home 71)
  (:insert 72)
  (:page-down 73)
  (:page-up 74)
  (:arrow-down 75)
  (:arrow-left 76)
  (:arrow-right 77)
  (:arrow-up 78)
  (:numpad-0 80)
  (:numpad-1 81)
  (:numpad-2 82)
  (:numpad-3 83)
  (:numpad-4 84)
  (:numpad-5 85)
  (:numpad-6 86)
  (:numpad-7 87)
  (:numpad-8 88)
  (:numpad-9 89)
  (:numpad-add 90)
  (:numpad-decimal 95)
  (:numpad-divide 96)
  (:numpad-enter 97)
  (:numpad-multiply 104)
  (:numpad-subtract 107)
  (:escape 120)
  (:f1 121)
  (:f2 122)
  (:f3 123)
  (:f4 124)
  (:f5 125)
  (:f6 126)
  (:f7 127)
  (:f8 128)
  (:f9 129)
  (:f10 130)
  (:f11 131)
  (:f12 132))

(cffi:defcenum key-action
  (:release 0)
  (:press 1)
  (:repeat 2))

(cffi:defcenum mouse-action
  (:press 0)
  (:release 1)
  (:motion 2))

(cffi:defcenum mouse-button
  (:left 1)
  (:right 2)
  (:middle 3)
  (:four 4)
  (:five 5)
  (:six 6)
  (:seven 7)
  (:eight 8)
  (:nine 9)
  (:ten 10)
  (:eleven 11))

(cffi:defcenum mouse-encoder-option
  (:size 3)
  (:any-button-pressed 4)
  (:track-last-cell 5))

(cffi:defcenum terminal-option
  (:userdata 1)
  (:write-pty 2)
  (:title-changed 6)
  (:foreground 12)
  (:background 13)
  (:scrollback-max-bytes 28)
  (:scrollback-max-lines 29))

(cffi:defcenum render-state-data
  (:columns 1)
  (:rows 2)
  (:dirty 3)
  (:row-iterator 4)
  (:background 5)
  (:foreground 6)
  (:cursor-visible 11)
  (:cursor-in-viewport 14)
  (:cursor-x 15)
  (:cursor-y 16))

(cffi:defcenum render-state-dirty
  (:false 0)
  (:partial 1)
  (:full 2))

(cffi:defcenum row-data
  (:dirty 1)
  (:raw 2)
  (:cells 3)
  (:viewport-y 6))

(cffi:defcenum raw-row-data
  (:wrap 1))

(cffi:defcenum cell-data
  (:raw 1)
  (:style 2)
  (:graphemes 4)
  (:background 5)
  (:foreground 6)
  (:styled 8)
  (:text 9))

(cffi:defcenum raw-cell-data
  (:wide 3))

(cffi:defcenum cell-width
  (:narrow 0)
  (:wide 1)
  (:spacer-tail 2)
  (:spacer-head 3))

(defconstant +terminal-data-scrollbar+ 9)
(defconstant +terminal-data-title+ 12)
(defconstant +terminal-data-mode+ 37)

(cffi:defcfun ("ghostty_terminal_new" %terminal-new) result
  (allocator :pointer)
  (terminal :pointer)
  (columns :uint16)
  (rows :uint16))

(cffi:defcfun ("ghostty_terminal_free" terminal-free) :void
  (terminal :pointer))

(cffi:defcfun ("ghostty_terminal_resize" %terminal-resize) result
  (terminal :pointer)
  (columns :uint16)
  (rows :uint16)
  (cell-width :uint32)
  (cell-height :uint32))

(cffi:defcfun ("ghostty_terminal_vt_write" %terminal-write) :void
  (terminal :pointer)
  (data :pointer)
  (length size-t))

(cffi:defcfun ("ghostty_terminal_set" %terminal-set) result
  (terminal :pointer)
  (option terminal-option)
  (value :pointer))

(cffi:defcfun ("ghostty_terminal_get" %terminal-get) result
  (terminal :pointer)
  (data :int)
  (out :pointer))

(defun terminal-new (columns rows)
  "Return a new terminal, COLUMNS wide and ROWS tall."
  (cffi:with-foreign-object (terminal :pointer)
    (check (%terminal-new (cffi:null-pointer) terminal columns rows))
    (cffi:mem-ref terminal :pointer)))

(defun terminal-resize (terminal columns rows &key (cell-width 0) (cell-height 0))
  "Resize TERMINAL to COLUMNS by ROWS.
CELL-WIDTH and CELL-HEIGHT are the size of one cell in pixels. Zero leaves
pixel-dependent reports unset."
  (check (%terminal-resize terminal columns rows cell-width cell-height))
  (values columns rows))

(defun terminal-write (terminal octets)
  "Feed OCTETS, a vector of (unsigned-byte 8), to TERMINAL."
  (cffi:with-pointer-to-vector-data (data octets)
    (%terminal-write terminal data (length octets)))
  octets)

(defun terminal-set-pointer (terminal option pointer)
  (check (%terminal-set terminal option (or pointer (cffi:null-pointer))))
  pointer)

(defun terminal-set-userdata (terminal pointer)
  "Pass POINTER through to every terminal callback."
  (terminal-set-pointer terminal :userdata pointer))

(defun terminal-set-write-pty (terminal callback)
  "Install CALLBACK as the function that receives bytes for the pty.
CALLBACK is a foreign function pointer called as
void callback(terminal, userdata, data, length). DATA is valid only for that
call. Pass NIL to drop replies such as a device-status report."
  (terminal-set-pointer terminal :write-pty callback))

(defun terminal-set-title-callback (terminal callback)
  "Install CALLBACK, called as void callback(terminal, userdata), when the title changes.
Pass NIL to ignore title changes. `terminal-title' reads the new title."
  (terminal-set-pointer terminal :title-changed callback))

(defun terminal-set-color (terminal target rgb)
  "Set TERMINAL's default :FOREGROUND or :BACKGROUND color.
RGB is a list of red, green, and blue bytes, or NIL to clear the default."
  (check-type target (member :foreground :background))
  (if rgb
      (cffi:with-foreign-object (color '(:struct color))
        (cffi:with-foreign-slots ((r g b) color (:struct color))
          (setf (values r g b) (values-list rgb)))
        (terminal-set-pointer terminal target color))
      (terminal-set-pointer terminal target nil))
  rgb)

(cffi:defcstruct scrollbar
  (total :uint64)
  (offset :uint64)
  (len :uint64))

(defun terminal-scrollbar (terminal)
  "Return the first visible row, total row count and visible row count of TERMINAL.
Rows are numbered from zero at the top of the scrollback."
  (cffi:with-foreign-object (bar '(:struct scrollbar))
    (check (%terminal-get terminal +terminal-data-scrollbar+ bar))
    (cffi:with-foreign-slots ((offset total len) bar (:struct scrollbar))
      (values offset total len))))

;; ghostty_terminal_scroll_viewport takes this by value. The tag is an int,
;; four padding bytes follow, and the union is 16 bytes so the struct is 24.
;; DELTA is the union's first word, an intptr_t. REST keeps that union 16 bytes.
(cffi:defcstruct scroll-viewport
  (tag :int)
  (padding :uint32)
  (delta :int64)
  (rest :uint64))

(unless (and (= 24 (cffi:foreign-type-size '(:struct scroll-viewport)))
             (= 8 (cffi:foreign-slot-offset '(:struct scroll-viewport) 'delta))
             (= 16 (cffi:foreign-slot-offset '(:struct scroll-viewport) 'rest)))
  (error "GhosttyTerminalScrollViewport must be 24 bytes with its value at byte 8."))

;; A by-value call returns an enum as a pointer, so take the status as an int.
(cffi:defcfun ("ghostty_terminal_scroll_viewport" %scroll-viewport) :int
  (terminal :pointer)
  (behavior (:struct scroll-viewport)))

(defun scroll-viewport-call (terminal tag delta)
  (check (cffi:foreign-enum-keyword
          'result
          (%scroll-viewport terminal (list 'tag tag
                                           'padding 0
                                           'delta delta
                                           'rest 0)))))

(defun scroll-viewport (terminal delta)
  "Scroll TERMINAL by DELTA rows. Negative moves into the scrollback."
  (scroll-viewport-call terminal 2 delta))

(defun scroll-to-row (terminal row)
  "Set the first visible row of TERMINAL to ROW, clamped to the scrollable range."
  (check-type row (integer 0 *))
  (scroll-viewport-call terminal 3 row))

(defun scroll-to-bottom (terminal)
  "Show the active area of TERMINAL."
  (scroll-viewport-call terminal 1 0))

(defun terminal-set-size (terminal option size)
  (cffi:with-foreign-object (value 'size-t)
    (setf (cffi:mem-ref value 'size-t) size)
    (check (%terminal-set terminal option value))))

(defun set-scrollback (terminal &key (lines nil lines-p) (bytes nil bytes-p))
  "Set TERMINAL's scrollback limits.
LINES is the maximum number of physical lines retained. BYTES is the maximum
allocation. Either limit may be omitted. Zero BYTES disables scrollback."
  (when lines-p
    (terminal-set-size terminal :scrollback-max-lines lines))
  (when bytes-p
    (terminal-set-size terminal :scrollback-max-bytes bytes))
  terminal)

(defun copied-string (string)
  (let ((pointer (cffi:foreign-slot-value string '(:struct ghostty-string) :ptr))
        (length (cffi:foreign-slot-value string '(:struct ghostty-string) :len)))
    (if (or (zerop length) (cffi:null-pointer-p pointer))
        ""
        (cffi:foreign-string-to-lisp pointer :count length :encoding :utf-8))))

(defun terminal-title (terminal)
  "Return the title the program set, or an empty string when it set none.
The result is a copy. The library's pointer lasts only until the next call
that changes TERMINAL."
  (cffi:with-foreign-object (title '(:struct ghostty-string))
    (check (%terminal-get terminal +terminal-data-title+ title))
    (copied-string title)))

(cffi:defcfun ("ghostty_render_state_new" %render-state-new) result
  (allocator :pointer)
  (state :pointer))

(cffi:defcfun ("ghostty_render_state_free" render-state-free) :void
  (state :pointer))

(cffi:defcfun ("ghostty_render_state_update" %render-state-update) result
  (state :pointer)
  (terminal :pointer))

(cffi:defcfun ("ghostty_render_state_clean" %render-state-clean) result
  (state :pointer))

(cffi:defcfun ("ghostty_render_state_get" %render-state-get) result
  (state :pointer)
  (data render-state-data)
  (out :pointer))

(defun render-state-new ()
  "Return a render state.
Update it from a terminal before reading rows."
  (cffi:with-foreign-object (state :pointer)
    (check (%render-state-new (cffi:null-pointer) state))
    (cffi:mem-ref state :pointer)))

(defun render-state-update (state terminal)
  "Copy the screen of TERMINAL into STATE.
Return the `render-state-dirty' value: `:false', `:partial', or `:full'."
  (check (%render-state-update state terminal))
  (render-dirty state))

(defun render-state-clean (state)
  "Mark every row in STATE clean.
Call this after the frame has been drawn."
  (check (%render-state-clean state))
  nil)

(defun render-value (state data out)
  (check (%render-state-get state data out)))

(defun render-dirty (state)
  "Return `:false', `:partial', or `:full' for the last update of STATE."
  (cffi:with-foreign-object (dirty 'render-state-dirty)
    (render-value state :dirty dirty)
    (cffi:mem-ref dirty 'render-state-dirty)))

(defun render-uint16 (state data)
  (cffi:with-foreign-object (value :uint16)
    (let ((result (render-value state data value)))
      (if (eq result :no-value)
          nil
          (cffi:mem-ref value :uint16)))))

(defun render-columns (state)
  "Return the width of STATE in cells."
  (render-uint16 state :columns))

(defun render-rows (state)
  "Return the height of STATE in cells."
  (render-uint16 state :rows))

(defun color-list (color)
  (list (cffi:foreign-slot-value color '(:struct color) 'r)
        (cffi:foreign-slot-value color '(:struct color) 'g)
        (cffi:foreign-slot-value color '(:struct color) 'b)))

(defun render-color (state data)
  (cffi:with-foreign-object (color '(:struct color))
    (let ((result (render-value state data color)))
      (if (eq result :no-value)
          nil
          (color-list color)))))

(defun render-background (state)
  "Return the default background of STATE as a list of red, green, and blue."
  (render-color state :background))

(defun render-foreground (state)
  "Return the default foreground of STATE as a list of red, green, and blue."
  (render-color state :foreground))

(defun render-bool (state data)
  (cffi:with-foreign-object (value :bool)
    (render-value state data value)
    (cffi:mem-ref value :bool)))

(defun render-cursor (state)
  "Return the cursor column, row, and whether it is visible.
The column and row are NIL when the cursor is outside the viewport."
  (values (render-uint16 state :cursor-x)
          (render-uint16 state :cursor-y)
          (render-bool state :cursor-visible)))

(cffi:defcfun ("ghostty_render_state_row_iterator_new" %row-iterator-new) result
  (allocator :pointer)
  (iterator :pointer))

(cffi:defcfun ("ghostty_render_state_row_iterator_free" row-iterator-free) :void
  (iterator :pointer))

(cffi:defcfun ("ghostty_render_state_row_iterator_next" row-next) :bool
  (iterator :pointer))

(cffi:defcfun ("ghostty_render_state_row_iterator_next_dirty" %row-next-dirty) :bool
  (iterator :pointer)
  (y :pointer))

(cffi:defcfun ("ghostty_render_state_row_get" %row-get) result
  (iterator :pointer)
  (data row-data)
  (out :pointer))

(cffi:defcfun ("ghostty_row_get" %raw-row-get) result
  (row :uint64)
  (data raw-row-data)
  (out :pointer))

(defun row-iterator-new ()
  "Return a row iterator.
`row-iterator-load' points it at a render state."
  (cffi:with-foreign-object (iterator :pointer)
    (check (%row-iterator-new (cffi:null-pointer) iterator))
    (cffi:mem-ref iterator :pointer)))

(defun row-iterator-load (state iterator)
  "Point ITERATOR at the rows captured by the last update of STATE.
The iterator is invalid after the next update of STATE."
  (cffi:with-foreign-object (slot :pointer)
    (setf (cffi:mem-ref slot :pointer) iterator)
    (render-value state :row-iterator slot))
  iterator)

(defun row-next-dirty (iterator)
  "Move ITERATOR to the next dirty row and return its viewport row.
Return NIL when no dirty row remains. Row 0 is a row, not the end."
  (cffi:with-foreign-object (y :uint16)
    (when (%row-next-dirty iterator y)
      (cffi:mem-ref y :uint16))))

(defun row-viewport-y (iterator)
  "Return the viewport row of ITERATOR's current row."
  (cffi:with-foreign-object (y :int32)
    (check (%row-get iterator :viewport-y y))
    (cffi:mem-ref y :int32)))

(defun row-wrapped-p (iterator)
  "Return T when ITERATOR's current row continues onto the next row."
  (cffi:with-foreign-objects ((row :uint64) (wrapped :bool))
    (check (%row-get iterator :raw row))
    (check (%raw-row-get (cffi:mem-ref row :uint64) :wrap wrapped))
    (cffi:mem-ref wrapped :bool)))

(cffi:defcfun ("ghostty_render_state_row_cells_new" %row-cells-new) result
  (allocator :pointer)
  (cells :pointer))

(cffi:defcfun ("ghostty_render_state_row_cells_free" row-cells-free) :void
  (cells :pointer))

(cffi:defcfun ("ghostty_render_state_row_cells_next" cell-next) :bool
  (cells :pointer))

(cffi:defcfun ("ghostty_render_state_row_cells_select" %cell-select) result
  (cells :pointer)
  (x :uint16))

(cffi:defcfun ("ghostty_render_state_row_cells_get" %cell-get) result
  (cells :pointer)
  (data cell-data)
  (out :pointer))

(cffi:defcfun ("ghostty_cell_get" %raw-cell-get) result
  (cell :uint64)
  (data raw-cell-data)
  (out :pointer))

(defun row-cells-new ()
  "Return a cell cursor for one row.
`row-cells-load' points it at the current row of an iterator."
  (cffi:with-foreign-object (cells :pointer)
    (check (%row-cells-new (cffi:null-pointer) cells))
    (cffi:mem-ref cells :pointer)))

(defun row-cells-load (iterator cells)
  "Point CELLS at the current row of ITERATOR.
CELLS is invalid after the next update of the render state."
  (cffi:with-foreign-object (slot :pointer)
    (setf (cffi:mem-ref slot :pointer) cells)
    (check (%row-get iterator :cells slot)))
  cells)

(defun cell-select (cells column)
  "Move CELLS to COLUMN, counting from 0."
  (check (%cell-select cells column))
  column)

(defun cell-width (cells)
  "Return the width class of the current cell.
:NARROW occupies one column. :WIDE starts a two-column character, followed
by :SPACER-TAIL. :SPACER-HEAD fills the last column when a wide character
wraps to the next row."
  (cffi:with-foreign-objects ((cell :uint64) (width 'cell-width))
    (check (%cell-get cells :raw cell))
    (check (%raw-cell-get (cffi:mem-ref cell :uint64) :wide width))
    (cffi:mem-ref width 'cell-width)))

(defun cell-text (cells)
  "Return the grapheme cluster in the current cell, or an empty string."
  (cffi:with-foreign-object (buffer '(:struct ghostty-buffer))
    (setf (cffi:foreign-slot-value buffer '(:struct ghostty-buffer) 'ptr)
          (cffi:null-pointer)
          (cffi:foreign-slot-value buffer '(:struct ghostty-buffer) 'cap) 0
          (cffi:foreign-slot-value buffer '(:struct ghostty-buffer) 'len) 0)
    (let ((result (%cell-get cells :text buffer)))
      (case result
        (:success "")
        (:out-of-space
         (let ((length (cffi:foreign-slot-value buffer '(:struct ghostty-buffer) 'len)))
           (cffi:with-foreign-object (bytes :uint8 length)
             (setf (cffi:foreign-slot-value buffer '(:struct ghostty-buffer) 'ptr) bytes
                   (cffi:foreign-slot-value buffer '(:struct ghostty-buffer) 'cap) length)
             (check (%cell-get cells :text buffer))
             (cffi:foreign-string-to-lisp
              bytes
              :count (cffi:foreign-slot-value buffer '(:struct ghostty-buffer) 'len)
              :encoding :utf-8))))
        (t (check result))))))

(defun cell-color (cells data)
  (cffi:with-foreign-object (color '(:struct color))
    (let ((result (%cell-get cells data color)))
      (case result
        (:success (color-list color))
        (:no-value nil)
        (t (check result))))))

(defun cell-foreground (cells)
  "Return the foreground of the current cell as red, green, and blue.
Return NIL when the cell uses the terminal default."
  (cell-color cells :foreground))

(defun cell-background (cells)
  "Return the background of the current cell as red, green, and blue.
Return NIL when the cell uses the terminal default."
  (cell-color cells :background))

(defun cell-styled-p (cells)
  "Return T when the current cell carries an explicit style."
  (cffi:with-foreign-object (styled :bool)
    (check (%cell-get cells :styled styled))
    (cffi:mem-ref styled :bool)))

(defun cell-style-flags (cells)
  "Return the style flags of the current cell.
Test them against the `+style-*' constants. The underline style is the three
bits at `+style-underline-shift+'."
  (cffi:with-foreign-object (style '(:struct style))
    (check (%cell-get cells :style style))
    (cffi:foreign-slot-value style '(:struct style) 'flags)))

(defun selected-row-text (cells left right)
  (cell-select cells left)
  (when (and (plusp left) (eq :spacer-tail (cell-width cells)))
    (decf left))
  ;; Read ordinary cells without allocating and decoding a UTF-8 string per cell.
  (cffi:with-foreign-objects ((point :uint32) (buffer '(:struct ghostty-buffer)))
    (cffi:with-foreign-slots ((ptr cap len) buffer (:struct ghostty-buffer))
      (setf ptr point cap 1)
      (with-output-to-string (out)
        (loop for x from left to right
              do (cell-select cells x)
              when (member (cell-width cells) '(:narrow :wide))
                do (cond
                     ((and (cell-styled-p cells)
                           (logtest +style-invisible+ (cell-style-flags cells)))
                      (write-char #\Space out))
                     ((eq :out-of-space (check (%cell-get cells :graphemes buffer)))
                      (write-string (cell-text cells) out))
                     ((zerop len) (write-char #\Space out))
                     (t (write-char (code-char (cffi:mem-ref point :uint32)) out))))))))

(defun render-selection-text (state from to &key continues-p)
  "Read inclusive cell indices FROM through TO from the viewport captured in STATE.
Indices start at zero in the top left. Return NIL for an invalid range.
Preserve hard line breaks, join soft wraps, and replace concealed text with spaces.
Set CONTINUES-P when the selection extends into the next viewport."
  ;; The plain terminal formatter reads live cells and includes concealed text.
  (let ((columns (render-columns state)))
    (unless (and (<= 0 from to) (< to (* columns (render-rows state))))
      (return-from render-selection-text nil))
    (let ((iterator (row-iterator-new))
          (cells nil))
      (unwind-protect
           (progn
             (setf cells (row-cells-new))
             (row-iterator-load state iterator)
             (with-output-to-string (out)
               (loop with first-row = (floor from columns)
                     with last-row = (floor to columns)
                     while (row-next iterator)
                     for y = (row-viewport-y iterator)
                     while (<= y last-row)
                     when (>= y first-row)
                       do (row-cells-load iterator cells)
                          (let* ((left (if (= y first-row) (mod from columns) 0))
                                 (right (if (= y last-row) (mod to columns) (1- columns)))
                                 (line (selected-row-text cells left right))
                                 (more (or (< y last-row) continues-p))
                                 (wrapped (and more (row-wrapped-p iterator))))
                            (write-string (if wrapped line (string-right-trim " " line)) out)
                            (when (and more (not wrapped))
                              (terpri out))))))
        (when cells (row-cells-free cells))
        (row-iterator-free iterator)))))

(cffi:defcfun ("ghostty_key_encoder_new" %key-encoder-new) result
  (allocator :pointer)
  (encoder :pointer))

(cffi:defcfun ("ghostty_key_encoder_free" key-encoder-free) :void
  (encoder :pointer))

(cffi:defcfun ("ghostty_key_encoder_set_from_terminal" %key-encoder-set-from-terminal) result
  (encoder :pointer)
  (terminal :pointer))

(cffi:defcfun ("ghostty_key_encoder_encode" %encode-key) result
  (encoder :pointer)
  (event :pointer)
  (buffer :pointer)
  (length size-t)
  (written :pointer))

(cffi:defcfun ("ghostty_key_event_new" %key-event-new) result
  (allocator :pointer)
  (event :pointer))

(cffi:defcfun ("ghostty_key_event_free" %key-event-free) :void
  (event :pointer))

(cffi:defcfun ("ghostty_key_event_set_action" %key-event-set-action) result
  (event :pointer)
  (action key-action))

(cffi:defcfun ("ghostty_key_event_set_key" %key-event-set-key) result
  (event :pointer)
  (key key))

(cffi:defcfun ("ghostty_key_event_set_mods" %key-event-set-mods) result
  (event :pointer)
  (mods :uint16))

(cffi:defcfun ("ghostty_key_event_set_unshifted_codepoint" %key-event-set-codepoint) result
  (event :pointer)
  (codepoint :uint32))

(cffi:defcfun ("ghostty_key_event_set_utf8" %key-event-set-utf8) result
  (event :pointer)
  (text-ptr :pointer)
  (text-len size-t))

(defun key-encoder-new ()
  "Return a key encoder with the default legacy modes.
`key-encoder-set-from-terminal' copies the modes of a live terminal."
  (cffi:with-foreign-object (encoder :pointer)
    (check (%key-encoder-new (cffi:null-pointer) encoder))
    (cffi:mem-ref encoder :pointer)))

(defun key-encoder-set-from-terminal (encoder terminal)
  "Copy TERMINAL's keyboard modes into ENCODER.
The copy is not live. Call this again after a write, because the program can
change modes in any write."
  (check (%key-encoder-set-from-terminal encoder terminal))
  encoder)

(defvar *event-text* (make-hash-table)
  "Foreign strings borrowed by key events, keyed by the event address.")

(defun release-event-text (event)
  (unless (cffi:null-pointer-p event)
    (let* ((address (cffi:pointer-address event))
           (text (gethash address *event-text*)))
      (when text
        (remhash address *event-text*)
        (cffi:foreign-free text)))))

(defun key-event-new ()
  "Return a key event.
Set its action, key, modifiers, and text, then pass it to `encode-key'."
  (cffi:with-foreign-object (event :pointer)
    (check (%key-event-new (cffi:null-pointer) event))
    (cffi:mem-ref event :pointer)))

(defun key-event-free (event)
  "Free EVENT and the text last given to `key-event-set-text'."
  (when event
    (release-event-text event)
    (%key-event-free event))
  nil)

(defun key-event-set-action (event action)
  "Set ACTION to `:press', `:release', or `:repeat'."
  (check (%key-event-set-action event action))
  action)

(defun key-event-set-key (event key)
  "Set the physical KEY of EVENT."
  (check (%key-event-set-key event key))
  key)

(defun key-event-set-mods (event mods)
  "Set the modifier bitmask of EVENT.
Combine the `+mod-*' constants."
  (check (%key-event-set-mods event mods))
  mods)

(defun key-event-set-codepoint (event codepoint)
  "Set the unshifted Unicode CODEPOINT of EVENT."
  (check (%key-event-set-codepoint event codepoint))
  codepoint)

(defun key-event-set-text (event text)
  "Set the UTF-8 text of EVENT to TEXT.
The encoder borrows the bytes until the next call or until `key-event-free'.
An empty TEXT clears it. Do not pass a control character. For a function key,
pass an empty string and set the key instead. The 16-byte string struct is
passed as a pointer and a length, which is its register layout on the System V
and AAPCS64 ABIs."
  (release-event-text event)
  (if (or (null text) (zerop (length text)))
      (check (%key-event-set-utf8 event (cffi:null-pointer) 0))
      (let ((pointer (cffi:foreign-string-alloc text :encoding :utf-8)))
        (setf (gethash (cffi:pointer-address event) *event-text*) pointer)
        (check (%key-event-set-utf8
                event
                pointer
                (loop for index from 0
                      until (zerop (cffi:mem-ref pointer :uint8 index))
                      finally (return index))))))
  text)

(defun encode-event (encode encoder event)
  (cffi:with-foreign-object (written 'size-t)
    (setf (cffi:mem-ref written 'size-t) 0)
    (let ((result (funcall encode encoder event (cffi:null-pointer) 0 written)))
      (case result
        (:success (make-array 0 :element-type '(unsigned-byte 8)))
        (:out-of-space
         (let* ((size (cffi:mem-ref written 'size-t))
                (octets (make-array size :element-type '(unsigned-byte 8))))
           (cffi:with-pointer-to-vector-data (pointer octets)
             (check (funcall encode encoder event pointer size written))
             (let ((used (cffi:mem-ref written 'size-t)))
               (if (= used size)
                   octets
                   (subseq octets 0 used))))))
        (t (check result))))))

(defun encode-key (encoder event)
  "Return the bytes EVENT produces under ENCODER.
An empty vector means the key produces no sequence."
  (encode-event #'%encode-key encoder event))

(cffi:defcstruct terminal-mode-config
  (mode :uint16)
  (enabled :bool))

(defun mouse-tracking-mode (terminal)
  "Return TERMINAL's active DEC mouse tracking mode, or zero when disabled.
9 reports presses, 1000 adds releases, 1002 adds drags, and 1003 adds hover."
  (cffi:with-foreign-object (config '(:struct terminal-mode-config))
    (cffi:with-foreign-slots ((mode enabled) config (:struct terminal-mode-config))
      (loop for number in '(1003 1002 1000 9)
            do (setf mode number)
               (check (%terminal-get terminal +terminal-data-mode+ config))
            when enabled return number
            finally (return 0)))))

(cffi:defcstruct mouse-encoder-size
  (size size-t)
  (screen-width :uint32)
  (screen-height :uint32)
  (cell-width :uint32)
  (cell-height :uint32)
  (padding-top :uint32)
  (padding-bottom :uint32)
  (padding-right :uint32)
  (padding-left :uint32))

(cffi:defcstruct mouse-position
  (x :float)
  (y :float))

(cffi:defcfun ("ghostty_mouse_encoder_new" %mouse-encoder-new) result
  (allocator :pointer)
  (encoder :pointer))

(cffi:defcfun ("ghostty_mouse_encoder_free" mouse-encoder-free) :void
  (encoder :pointer))

(cffi:defcfun ("ghostty_mouse_encoder_set_from_terminal" %mouse-encoder-set-from-terminal) result
  (encoder :pointer)
  (terminal :pointer))

(cffi:defcfun ("ghostty_mouse_encoder_set" %mouse-encoder-set) result
  (encoder :pointer)
  (option mouse-encoder-option)
  (value :pointer))

(cffi:defcfun ("ghostty_mouse_encoder_encode" %encode-mouse) result
  (encoder :pointer)
  (event :pointer)
  (buffer :pointer)
  (length size-t)
  (written :pointer))

(cffi:defcfun ("ghostty_mouse_event_new" %mouse-event-new) result
  (allocator :pointer)
  (event :pointer))

(cffi:defcfun ("ghostty_mouse_event_free" mouse-event-free) :void
  (event :pointer))

(cffi:defcfun ("ghostty_mouse_event_set_action" %mouse-event-set-action) result
  (event :pointer)
  (action mouse-action))

(cffi:defcfun ("ghostty_mouse_event_set_button" %mouse-event-set-button) result
  (event :pointer)
  (button mouse-button))

(cffi:defcfun ("ghostty_mouse_event_clear_button" %mouse-event-clear-button) result
  (event :pointer))

(cffi:defcfun ("ghostty_mouse_event_set_mods" %mouse-event-set-mods) result
  (event :pointer)
  (mods :uint16))

(cffi:defcfun ("ghostty_mouse_event_set_position" %mouse-event-set-position) :int
  (event :pointer)
  (position (:struct mouse-position)))

(defun mouse-encoder-new ()
  "Return a mouse encoder with reporting disabled."
  (cffi:with-foreign-object (encoder :pointer)
    (check (%mouse-encoder-new (cffi:null-pointer) encoder))
    (cffi:mem-ref encoder :pointer)))

(defun mouse-encoder-set-from-terminal (encoder terminal)
  "Copy TERMINAL's current mouse tracking mode and output format into ENCODER."
  (check (%mouse-encoder-set-from-terminal encoder terminal))
  encoder)

(defun mouse-encoder-set-size (encoder columns rows cell-width cell-height)
  "Map positions to a COLUMNS by ROWS grid with cell dimensions in pixels.
Positions are relative to the top left of the grid, excluding any padding."
  (cffi:with-foreign-object (size '(:struct mouse-encoder-size))
    (setf (cffi:mem-ref size '(:struct mouse-encoder-size))
          (list 'size (cffi:foreign-type-size '(:struct mouse-encoder-size))
                'screen-width (* columns cell-width)
                'screen-height (* rows cell-height)
                'cell-width cell-width 'cell-height cell-height
                'padding-top 0 'padding-bottom 0 'padding-right 0 'padding-left 0))
    (check (%mouse-encoder-set encoder :size size)))
  encoder)

(defun mouse-encoder-set-flag (encoder option enabled)
  (cffi:with-foreign-object (value :bool)
    (setf (cffi:mem-ref value :bool) enabled)
    (check (%mouse-encoder-set encoder option value)))
  encoder)

(defun mouse-encoder-set-track-last-cell (encoder enabled)
  "When ENABLED, suppress motion within the last reported cell.
Pixel reporting still sends every motion."
  (mouse-encoder-set-flag encoder :track-last-cell enabled))

(defun mouse-encoder-set-any-button-pressed (encoder pressed)
  "Tell ENCODER whether a button is held, for button-event tracking."
  (mouse-encoder-set-flag encoder :any-button-pressed pressed))

(defun mouse-event-new ()
  "Return a reusable mouse event for `encode-mouse'."
  (cffi:with-foreign-object (event :pointer)
    (check (%mouse-event-new (cffi:null-pointer) event))
    (cffi:mem-ref event :pointer)))

(defun mouse-event-set-action (event action)
  "Set ACTION to `:press', `:release', or `:motion'."
  (check (%mouse-event-set-action event action))
  action)

(defun mouse-event-set-button (event button)
  "Set EVENT's BUTTON, or pass NIL for motion with no button held."
  (check (if button
             (%mouse-event-set-button event button)
             (%mouse-event-clear-button event)))
  button)

(defun mouse-event-set-mods (event mods)
  "Set EVENT's modifier bitmask to MODS, a combination of `+mod-*' constants."
  (check (%mouse-event-set-mods event mods))
  mods)

(defun mouse-event-set-position (event x y)
  "Set EVENT's position in pixels relative to the grid."
  (check (cffi:foreign-enum-keyword
          'result
          (%mouse-event-set-position event (list 'x (float x 1.0f0) 'y (float y 1.0f0)))))
  (values x y))

(defun encode-mouse (encoder event)
  "Return the bytes EVENT produces under ENCODER.
An empty vector means the mouse event produces no sequence."
  ;; Ghostty's vectorized grid conversion divides 0 by 0 in unused lanes.
  #+sbcl (sb-int:with-float-traps-masked (:invalid)
           (encode-event #'%encode-mouse encoder event))
  #-sbcl (encode-event #'%encode-mouse encoder event))

(cffi:defcfun ("ghostty_paste_is_safe" %paste-safe-p) :bool
  (data :pointer)
  (length size-t))

(cffi:defcfun ("ghostty_paste_encode" %paste-encode) result
  (data :pointer)
  (data-length size-t)
  (bracketed :bool)
  (buffer :pointer)
  (buffer-length size-t)
  (written :pointer))

(defun paste-safe-p (octets)
  "Return T when OCTETS has no newline, carriage return, or bracketed-paste end.
This check ignores the terminal's modes. A newline is safe inside a bracketed
paste, and unsafe outside one."
  (cffi:with-pointer-to-vector-data (data octets)
    (%paste-safe-p data (length octets))))

(defun paste-encode (octets &key bracketed)
  "Return OCTETS encoded for the pty.
OCTETS is copied. Control bytes other than a newline become spaces. Newlines
become carriage returns unless BRACKETED is true, in which case the result is
wrapped in bracketed-paste markers."
  (let ((data (make-array (length octets) :element-type '(unsigned-byte 8))))
    (replace data octets)
    (cffi:with-pointer-to-vector-data (data-pointer data)
      (cffi:with-foreign-object (written 'size-t)
        (setf (cffi:mem-ref written 'size-t) 0)
        (let ((result (%paste-encode data-pointer (length data) bracketed
                                     (cffi:null-pointer) 0 written)))
          (case result
            (:success (make-array 0 :element-type '(unsigned-byte 8)))
            (:out-of-space
             (let* ((size (cffi:mem-ref written 'size-t))
                    (encoded (make-array size :element-type '(unsigned-byte 8))))
               (cffi:with-pointer-to-vector-data (buffer encoded)
                 (check (%paste-encode data-pointer (length data) bracketed
                                       buffer size written))
                 (let ((used (cffi:mem-ref written 'size-t)))
                   (if (= used size)
                       encoded
                       (subseq encoded 0 used))))))
            (t (check result))))))))
