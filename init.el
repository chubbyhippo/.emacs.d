;;; -*- lexical-binding: t -*-
(use-package emacs
  :custom
  (backup-directory-alist '(("." . "~/.emacs.d/backups")))
  (bookmark-save-flag t)
  (completion-eager-display t)
  (completion-eager-update t)
  (completion-ignore-case t)
  (completion-preview-ignore-case t)
  (completion-preview-minimum-symbol-length 1)
  (completion-show-help nil)
  (completion-styles '(basic substring flex initials partial-completion))
  (completions-detailed t)
  (completions-format 'vertical)
  (completions-max-height 8)
  (completions-sort 'historical)
  (display-line-numbers 'relative)
  (electric-pair-delete-adjacent-pairs t)
  (global-auto-revert-non-file-buffers t)
  (isearch-lazy-count t)
  (context-menu-mode 1)
  (delete-selection-mode 1)
  (electric-pair-mode 1)
  (global-auto-revert-mode 1)
  (global-completion-preview-mode 1)
  (global-so-long-mode 1)
  (major-mode-remap-alist
   '((c++-mode . c++-ts-mode)
     (c-mode . c-ts-mode)
     (java-mode . java-ts-mode)
     (python-mode . python-ts-mode)))
  (mouse-1-double-click-prefer-symbols t)
  (pixel-scroll-precision-mode 1)
  (read-buffer-completion-ignore-case t)
  (read-file-name-completion-ignore-case t)
  (recentf-mode 1)
  (repeat-mode 1)
  (ring-bell-function 'ignore)
  (save-place-mode 1)
  (savehist-mode 1)
  (select-active-regions nil)
  (set-mark-command-repeat-pop t)
  (speedbar-prefer-window t)
  (speedbar-show-unknown-files t)
  (speedbar-use-images nil)
  (tab-always-indent 'complete)
  (tool-bar-mode nil)
  (use-short-answers t)
  (which-key-mode 1)
  (windmove-default-keybindings '([ignore] shift))
  (windmove-mode 1)
  (windmove-swap-states-default-keybindings '([ignore] control shift))

  :init
  (set-face-attribute 'default nil
                      :family "JetBrainsMonoNL Nerd Font"
                      :foundry "JB"
                      :height 155
                      :weight 'regular
                      :slant 'normal
                      :foreground "black"
                      :background "white"))

(use-package completion-preview
  :bind (:map completion-preview-active-mode-map
              ("M-i" . completion-preview-insert-word)
              ("M-n" . completion-preview-next-candidate)
              ("M-p" . completion-preview-prev-candidate)))

(use-package eglot
  :bind (:map eglot-mode-map
              ("C-c a" . eglot-code-actions)
              ("C-c f" . eglot-format)
              ("C-c e" . eglot-code-action-extract)
              ("C-c i" . eglot-inlay-hints-mode)
              ("C-c l" . eglot-events-buffer)
              ("C-c o" . eglot-code-action-organize-imports)
              ("C-c q" . eglot-code-action-quickfix)
              ("C-c r" . eglot-rename)
              ("C-c s" . eglot-shutdown)
              ("C-c R" . eglot-reconnect))
  :hook ((c++-ts-mode
          c-ts-mode
          go-ts-mode
          java-ts-mode
          python-ts-mode
          rust-ts-mode
          typescript-ts-mode)
         . eglot-ensure))

(use-package minibuffer
  :bind (:map minibuffer-local-completion-map
              ("C-n" . minibuffer-next-completion)
              ("C-p" . minibuffer-previous-completion)
         :map completion-in-region-mode-map
              ("C-n" . minibuffer-next-completion)
              ("C-p" . minibuffer-previous-completion)))

(use-package expreg
  :ensure t
  :bind (("C--" . expreg-contract)
         ("C-=" . expreg-expand)
         (:repeat-map expreg-repeat-map
                      ("-" . expreg-contract)
                      ("=" . expreg-expand))))

(use-package multiple-cursors
  :ensure t
  :bind (("C-S-c C-S-c" . mc/edit-lines)
         ("C->" . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)
         ("C-c C-<" . mc/mark-all-like-this)))
