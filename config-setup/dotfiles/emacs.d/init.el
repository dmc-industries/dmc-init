;;; init.el --- my config -*- lexical-binding: t; -*-

;; ============================================================================
;; Display
;; ============================================================================

;; Compilation
(global-set-key (kbd "<f5>") #'project-compile)

(defun my/sanitize-compile ()
  "Build and run the sanitizer binary in the project root."
  (interactive)
  (require 'project)
  (let ((default-directory (project-root (project-current t)))
        (compile-command "./build.sh --sanitize && ./build/pqx-asan"))
    (compile compile-command)))

(global-set-key (kbd "<f6>") #'my/sanitize-compile)

;; Show compile output in a short full-width window at the bottom
(setq display-buffer-alist
      '(("\\*compilation\\*"
         (display-buffer-at-bottom)
         (window-height . 0.3))))

;; Don't truncate long lines in compilation output
(setq compilation-max-output-line-length nil)

(defun my/close-compilation-window ()
  "Close the window showing the compilation buffer."
  (interactive)
  (if-let* ((win (get-buffer-window "*compilation*" t)))
      (delete-window win)
    (user-error "No compilation window")))

(global-set-key (kbd "<f7>") #'my/close-compilation-window)

;; Disable autosave turds
(setq create-lockfiles nil)

;; Line numbers everywhere
(global-display-line-numbers-mode 1)

;; Relative numbers (like Vim) — useful for jumping with M-g g
;; (setq display-line-numbers-type 'relative)

;; Column number in the modeline
(column-number-mode 1)

;; Highlight the current line
(global-hl-line-mode 1)

;; Match parentheses
(show-paren-mode 1)
(setq show-paren-delay 0)

;; Pixel-precise smooth scrolling (Emacs 29+; GUI only, no-op in -nw)
(pixel-scroll-precision-mode 1)

;; Don't blink the cursor — distracting
(blink-cursor-mode 0)

;; Strip GUI chrome (free up screen space; no-op in -nw)
(menu-bar-mode 0)
(when (fboundp 'tool-bar-mode) (tool-bar-mode 0))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode 0))

;; Bigger default font (GUI only; terminal uses the terminal's font)
(set-face-attribute 'default nil :height 160)

;; ============================================================================
;; Behavior
;; ============================================================================

;; y/n instead of yes/no for prompts
(setopt use-short-answers t)

;; Auto-reload files changed on disk (e.g., by git pull or another editor)
(global-auto-revert-mode 1)
(setq global-auto-revert-non-file-buffers t)

;; Remember recently opened files (C-x C-r to access)
(recentf-mode 1)
(setq recentf-max-saved-items 50)

;; Remember minibuffer history across restarts
(savehist-mode 1)

;; Remember cursor position in files
(save-place-mode 1)

;; Don't show the splash screen
(setq inhibit-startup-message t)

;; ============================================================================
;; Editing
;; ============================================================================

;; Use spaces, not tabs, with width 4
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(setq-default c-basic-offset 4)

;; Delete selected text when typing (like every other editor)
(delete-selection-mode 1)

;; Wrap long lines at word boundaries instead of mid-word
(global-visual-line-mode 1)

;; Final newline on save — POSIX expects this
(setq require-final-newline t)

;; ============================================================================
;; Files
;; ============================================================================

;; Move backup files (file~) out of the project
(setq backup-directory-alist '(("." . "~/.emacs.d/backups")))
(make-directory "~/.emacs.d/backups" t)

;; Move auto-save files (#file#) out of the project
(setq auto-save-file-name-transforms
      '((".*" "~/.emacs.d/auto-save/" t)))
(make-directory "~/.emacs.d/auto-save" t)

;; Keep 5 numbered backups, delete older ones automatically
(setq version-control t
      delete-old-versions t
      kept-new-versions 5
      kept-old-versions 0)

;; ============================================================================
;; Convenience
;; ============================================================================

;; Use ibuffer (richer) for C-x C-b
(global-set-key (kbd "C-x C-b") 'ibuffer)

;; Quick access to recent files
(global-set-key (kbd "C-x C-r") 'recentf-open-files)

;; macOS only: make the Command key Meta (ignored on Linux)
(setq mac-command-modifier 'meta)

;; ============================================================================
;; C/C++
;; ============================================================================

;; Auto-pair brackets in code
(electric-pair-mode 1)

;; Show trailing whitespace in programming buffers
(add-hook 'prog-mode-hook
          (lambda () (setq show-trailing-whitespace t)))

;; ============================================================================
;; Theme
;; ============================================================================

;; Hercules — amber monochrome (~/.emacs.d/themes/hercules-theme.el)
(add-to-list 'custom-theme-load-path "~/.emacs.d/themes/")
(load-theme 'hercules t)
