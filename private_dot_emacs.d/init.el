;;; init.el --- Emacs configuration -*- lexical-binding: t; -*-

;; Keep Emacs' generated settings out of this file.
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file :no-error))

;; Package repositories.
(require 'package)
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://melpa.org/packages/")))
(package-initialize)

;; Install and load the Zenburn theme.
(unless (package-installed-p 'zenburn-theme)
  (unless package-archive-contents
    (package-refresh-contents))
  (package-install 'zenburn-theme))
(load-theme 'zenburn t)

;; General defaults.
(setq inhibit-startup-screen t
      initial-scratch-message nil
      use-short-answers t
      ring-bell-function 'ignore
      create-lockfiles nil
      make-backup-files nil
      auto-save-default nil
      scroll-conservatively 101
      scroll-margin 3
      sentence-end-double-space nil
      default-input-method nil)

(setq-default indent-tabs-mode nil
              tab-width 4)

(menu-bar-mode -1)
(when (display-graphic-p)
  (tool-bar-mode -1)
  (scroll-bar-mode -1))

(global-display-line-numbers-mode 1)
(column-number-mode 1)
(show-paren-mode 1)
(electric-pair-mode 1)
(delete-selection-mode 1)
(save-place-mode 1)
(global-auto-revert-mode 1)
(recentf-mode 1)

;;; init.el ends here
