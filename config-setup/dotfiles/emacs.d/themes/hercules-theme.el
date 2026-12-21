;;; hercules-theme.el --- amber monochrome, old-terminal style -*- lexical-binding: t; -*-

;; Install: ~/.emacs.d/themes/hercules-theme.el
;; Enable in init.el:
;;   (add-to-list 'custom-theme-load-path "~/.emacs.d/themes/")
;;   (load-theme 'hercules t)

;; Palette — four brightness levels of amber, nothing else
;;   bright : #ffb000   (classic amber phosphor)
;;   normal : #e08800
;;   dim    : #a06000
;;   faint  : #5c3800
;;   panel  : #1a0f00
;;   bg     : #000000

;; v2 (2026-12-21):
;; - No italic anywhere.  On a terminal without italics Emacs draws italic
;;   text as "dim" (half brightness), which made comments unreadable.
;; - The panel shade (current line, diff backgrounds) has a fallback for
;;   256-color terminals.  There "#1a0f00" was rounded to dark red.

(deftheme hercules
  "Amber monochrome theme, Hercules/amber-CRT style.")

(let* ((bright "#ffb000")
       (normal "#e08800")
       (dim    "#a06000")
       (faint  "#5c3800")
       (panel  "#1a0f00")
       (bg     "#000000")
       ;; Comment text.  Too dark for you?  Use "#c07400" here.
       (comment dim)
       ;; Panel on terminals with fewer than 16M colors: a dark gray that
       ;; exists in the 256-color table, so it is not rounded to red.
       (panel-256 "#303030")
       ;; Matches the GUI and true-color terminals.
       (tc '((class color) (min-colors 16777216))))

  (custom-theme-set-faces
   'hercules

   ;; ---- Core UI ------------------------------------------------------------
   `(default        ((t (:foreground ,normal :background ,bg))))
   `(cursor         ((t (:background ,bright))))
   `(region         ((t (:foreground ,bg :background ,normal))))
   `(hl-line        ((,tc (:background ,panel))
                     (t   (:background ,panel-256))))
   `(fringe         ((t (:foreground ,faint :background ,bg))))
   `(vertical-border ((t (:foreground ,dim))))
   `(line-number    ((t (:foreground ,dim :background ,bg))))
   `(line-number-current-line
     ((,tc (:foreground ,bright :background ,panel :weight bold))
      (t   (:foreground ,bright :background ,panel-256 :weight bold))))
   `(mode-line      ((t (:foreground ,bg :background ,normal :weight bold :box nil))))
   `(mode-line-inactive ((t (:foreground ,bg :background ,dim :box nil))))
   `(minibuffer-prompt ((t (:foreground ,bright :weight bold))))
   `(link           ((t (:foreground ,bright :underline t))))
   `(link-visited   ((t (:foreground ,dim :underline t))))
   `(highlight      ((t (:foreground ,bg :background ,normal))))
   `(shadow         ((t (:foreground ,dim))))
   `(error          ((t (:foreground ,bg :background ,bright :weight bold))))
   `(warning        ((t (:foreground ,bright :weight bold))))
   `(success        ((t (:foreground ,bright))))
   `(trailing-whitespace ((t (:background ,dim))))
   `(show-paren-match ((t (:foreground ,bg :background ,bright :weight bold))))
   `(show-paren-mismatch ((t (:foreground ,bright :background ,faint :weight bold))))

   ;; ---- Search -------------------------------------------------------------
   `(isearch        ((t (:foreground ,bg :background ,bright :weight bold))))
   `(lazy-highlight ((t (:foreground ,bg :background ,dim))))
   `(match          ((t (:foreground ,bg :background ,normal))))

   ;; ---- Syntax — monochrome discipline: brightness + bold only -------------
   `(font-lock-comment-face       ((t (:foreground ,comment :slant normal))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,comment :slant normal))))
   `(font-lock-doc-face           ((t (:foreground ,comment :slant normal))))
   `(font-lock-string-face        ((t (:foreground ,bright))))
   `(font-lock-constant-face      ((t (:foreground ,bright))))
   `(font-lock-number-face        ((t (:foreground ,bright))))
   `(font-lock-function-name-face ((t (:foreground ,bright :weight bold))))
   `(font-lock-variable-name-face ((t (:foreground ,normal))))
   `(font-lock-keyword-face       ((t (:foreground ,normal :weight bold))))
   `(font-lock-type-face          ((t (:foreground ,normal :weight bold))))
   `(font-lock-builtin-face       ((t (:foreground ,normal :weight bold))))
   `(font-lock-preprocessor-face  ((t (:foreground ,normal :weight bold))))
   `(font-lock-warning-face       ((t (:foreground ,bg :background ,bright :weight bold))))

   ;; ---- Completion / minibuffer lists -------------------------------------
   `(completions-common-part      ((t (:foreground ,bright :weight bold))))
   `(completions-first-difference ((t (:foreground ,bright))))

   ;; ---- Dired / ibuffer ----------------------------------------------------
   `(dired-directory ((t (:foreground ,bright :weight bold))))
   `(dired-header    ((t (:foreground ,bright :weight bold))))
   `(dired-symlink   ((t (:foreground ,normal :underline t))))
   `(dired-ignored   ((t (:foreground ,faint))))

   ;; ---- Compile pane -------------------------------------------------------
   `(compilation-info    ((t (:foreground ,bright))))
   `(compilation-error   ((t (:foreground ,bright :weight bold))))
   `(compilation-warning ((t (:foreground ,normal :weight bold))))
   `(compilation-line-number ((t (:foreground ,dim))))
   `(compilation-mode-line-exit ((t (:foreground ,bright :weight bold))))
   `(compilation-mode-line-fail ((t (:foreground ,bright :weight bold))))

   ;; ---- Diff ---------------------------------------------------------------
   `(diff-added     ((,tc (:foreground ,bright :background ,panel))
                     (t   (:foreground ,bright :background ,panel-256))))
   `(diff-removed   ((t (:foreground ,faint))))
   `(diff-changed   ((,tc (:background ,panel))
                     (t   (:background ,panel-256))))
   `(diff-header    ((t (:foreground ,bright :weight bold))))
   `(diff-file-header
     ((,tc (:foreground ,bright :weight bold :background ,panel))
      (t   (:foreground ,bright :weight bold :background ,panel-256))))))

(provide-theme 'hercules)
;;; hercules-theme.el ends here
