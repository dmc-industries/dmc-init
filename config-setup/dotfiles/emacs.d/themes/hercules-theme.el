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

(deftheme hercules
  "Amber monochrome theme, Hercules/amber-CRT style.")

(let ((bright "#ffb000")
      (normal "#e08800")
      (dim    "#a06000")
      (faint  "#5c3800")
      (panel  "#1a0f00")
      (bg     "#000000"))

  (custom-theme-set-faces
   'hercules

   ;; ---- Core UI ------------------------------------------------------------
   `(default        ((t (:foreground ,normal :background ,bg))))
   `(cursor         ((t (:background ,bright))))
   `(region         ((t (:foreground ,bg :background ,normal))))
   `(hl-line        ((t (:background ,panel))))
   `(fringe         ((t (:foreground ,faint :background ,bg))))
   `(vertical-border ((t (:foreground ,dim))))
   `(line-number    ((t (:foreground ,dim :background ,bg))))
   `(line-number-current-line ((t (:foreground ,bright :background ,panel :weight bold))))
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

   ;; ---- Syntax — monochrome discipline: brightness + bold/italic only ------
   `(font-lock-comment-face       ((t (:foreground ,dim :slant italic))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,dim :slant italic))))
   `(font-lock-doc-face           ((t (:foreground ,dim :slant italic))))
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
   `(dired-symlink   ((t (:foreground ,normal :slant italic))))
   `(dired-ignored   ((t (:foreground ,faint))))

   ;; ---- Compile pane -------------------------------------------------------
   `(compilation-info    ((t (:foreground ,bright))))
   `(compilation-error   ((t (:foreground ,bright :weight bold))))
   `(compilation-warning ((t (:foreground ,normal :weight bold))))
   `(compilation-line-number ((t (:foreground ,dim))))
   `(compilation-mode-line-exit ((t (:foreground ,bright :weight bold))))
   `(compilation-mode-line-fail ((t (:foreground ,bright :weight bold))))

   ;; ---- Diff ---------------------------------------------------------------
   `(diff-added     ((t (:foreground ,bright :background ,panel))))
   `(diff-removed   ((t (:foreground ,faint))))
   `(diff-changed   ((t (:background ,panel))))
   `(diff-header    ((t (:foreground ,bright :weight bold))))
   `(diff-file-header ((t (:foreground ,bright :weight bold :background ,panel))))))

(provide-theme 'hercules)
;;; hercules-theme.el ends here
