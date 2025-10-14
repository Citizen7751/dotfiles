;; ----------------------------------------------------------------------
;; UTF-8

(when (eq system-type 'windows-nt)
  (set-language-environment "UTF-8")
  (setq locale-coding-system 'utf-8)
  (prefer-coding-system 'utf-8) 
  (set-default-coding-systems 'utf-8)
  (set-terminal-coding-system 'utf-8)
  (set-keyboard-coding-system 'utf-8)
  (set-file-name-coding-system 'utf-8)
  (setq-default buffer-file-coding-system 'utf-8)
  (setq coding-system-for-read 'utf-8)
  (setq coding-system-for-write 'utf-8))

;; ----------------------------------------------------------------------
;; Packages

(require 'package)
(add-to-list 'package-archives 
	     '("melpa" . "https://melpa.org/packages/"))

(package-initialize)
(setq package-check-signature nil)

(use-package magit :ensure t :config)
(use-package smex :ensure t :config)
(use-package evil :ensure t :config)
(use-package multiple-cursors :ensure t :config)
(use-package markdown-mode :ensure t :config)
(use-package rainbow-mode :ensure t :config)
;;(use-package eglot :ensure t :config)

(use-package eglot
  :ensure t
  :config
  (setq eglot-ignored-server-capabilities
        '(:documentFormattingProvider
          :documentRangeFormattingProvider
          :codeActionProvider
          :documentOnTypeFormattingProvider
          :renameProvider
          ;;:inlayHintProvider
		  ))

  (add-hook 'eglot-managed-mode-hook
            (lambda ()
              (remove-hook 'before-save-hook #'eglot-format-buffer t)
              (electric-indent-local-mode -1)
              (electric-pair-local-mode -1)
              (electric-layout-local-mode -1)))

  ;;(setq eglot-stay-out-of '(flymake eldoc))

  (add-hook 'eglot-managed-mode-hook
            (lambda ()
              (company-mode 1)
              (flymake-mode 1)))
)

(use-package company
  :ensure t
  :init
  (setq company-clang-executable "C:/Program Files/LLVM/bin/clangd.exe")
  (global-company-mode)
  :config
;;  (setq company-idle-delay 0.2)
  (setq company-minimum-prefix-length 1))

(when (not (eq 'display-graphic-p nil))
  (use-package auctex :ensure t :config)
  (use-package darkroom :ensure t :config))

(use-package nasm-mode :ensure t :config)
(use-package zone-tmux-clock :ensure t :config)


;;-------------------------------------------------------------------------
;;Custom functions

(defun my/def_read_only () (read-only-mode 1))

(defun my/progmode ()
  (display-fill-column-indicator-mode 1)
  (display-line-numbers-mode 1)
  (rainbow-mode 1)
  (electric-pair-mode 1)
  (electric-indent-mode nil)
  (when (eq major-mode 'emacs-lisp-mode)
	(electric-pair-mode 1)))

(defun my/org-mode ()
  (electric-pair-mode 1)
  (electric-indent-mode -1))


;;Toggle EVIl mode
(defvar is-evil-on nil)

(defun my/toggle-evil ()
  (if (eq is-evil-on nil)
	  (progn
		(evil-mode 1)
		(setq is-evil-on t))
	(progn
	  (evil-mode 0)
	  (setq is-evil-on nil))))


;;Toggle Overwrite mode
(defvar is-ow-on nil)

(defun my/toggle-overwrite-mode ()
  (if (eq is-ow-on nil)
	  (progn
		(overwrite-mode 1)
		(setq is-ow-on t))
	(progn
	  (overwrite-mode 0)
	  (setq is-ow-on nil))))

;;Toggle Line Numbers
(defvar is-ln-on nil)

(defun my/toggle-line-numbers ()
  (if (eq is-ln-on nil)
	  (progn
		(display-line-numbers-mode 1)
		(setq is-ln-on t))
	(progn
	  (display-line-numbers-mode 0)
	  (setq is-ln-on nil))))


;; ----------------------------------------------------------------------
;;Editor

(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(global-visual-line-mode t)
(setq column-number-mode t)
(recentf-mode t)
(setq-default electric-indent-mode nil)
;;(setq gdb-many-windows t)

;;IDO
(setq ido-enable-flex-matching t)
(setq ido-everywhere t)
(setq ido-create-new-buffer 'always)
(setq-default confirm-nonexistent-file-or-buffer nil)
(ido-mode 1)

(setq-default display-line-numbers-type 'absolute)
;;(setq-default display-line-numbers-type 'relative)
;;(global-display-line-numbers-mode 1)

;;Programming Mode
(setq-default fill-column 80)
(add-hook 'prog-mode-hook #'my/progmode)

;;Org-Mode
(add-hook 'org-mode-hook #'my/org-mode)

(display-time)
(display-battery-mode)
(setq-default indent-tabs-mode t)
(setq-default tab-width 4)
(setq c-basic-offset 4)
(setq basic-offset 4)

;;Company
(setq company-dabbrev-other-buffers nil)
(setq company-dabbrev-downcase nil)
(setq dabbrev-abbrev-char-regexp "[^[:space:]]+")

;;UI Customization
(when (not (eq 'display-graphic-p nil))

  ;;Modus Vivendi
  (load-theme 'modus-vivendi t)

  ;;Pleasent Theme
  ;; (add-to-list 'custom-theme-load-path "~/.emacs.d/themes/")
  ;;(load-theme 'pleasent t)


  ;;Underwater Theme
  ;;(load-theme 'underwater t)
  ;;extra ido-ra színek
  
  (global-font-lock-mode t)
  
  (when (eq system-type 'windows-nt)
	(set-frame-font "Iosevka NF"))

  ;; (when (eq system-type 'gnu/linux)
  ;;   (set-frame-font "")) ;;For future, Iosevka
  
  ;;(set-frame-parameter (selected-frame) 'alpha '(95 . 95))
  )

;; ----------------------------------------------------------------------
;; Eglot

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '(c-mode . ("C:/Program Files/LLVM/bin/clangd.exe"
						   "-clang-tidy"
						   "--completion-style=detailed"))
			   ;; (c++-mode . ("C:/Program Files/LLVM/bin/clangd.exe"
			   ;; 				"-clang-tidy"
			   ;; 				"--completion-style=detailed"))
))

(setq eglot-workspace-configuration
      '((:clangd . (:compilationDatabasePath "build"))))

;; ----------------------------------------------------------------------
;;Literate programming within Org-Mode with C and Python

(require 'ob-C)

(org-babel-do-load-languages
 'org-babel-load-languages
 '((emacs-lisp . t)
   (C . t)
   (python . t)))


;;For C
(setq org-babel-C-compiler
	  (format "%s %s"
;;--------------------------------------------------------------
;; Compilers
			  "gcc"
			  ;;"clang"
			  ;;"x86_64-w64-mingw32-gcc"
;;--------------------------------------------------------------
;; Flags
			  (format "%s %s %s" ;;[Warnings] [Debug] [Release]
;;--------------------------------------------------------------
					  "-Wall -Wextra"
					  "-std=c17 -g"
					  "";"-s -O3"
					  )));

(setq org-confirm-babel-evaluate nil)
(setq org-babel-C-verbose nil)
;;(add-to-list 'org-babel-tangle-lang-exts '("C" . "c"))

;;For Python
(setq org-babel-python-command "python3")

;; ----------------------------------------------------------------------
;; LaTeX with AUCTex

(when (not (eq 'display-graphic-p nil))
  (setq TeX-engine 'default)
  (setq TeX-parse-self t)
  (setq TeX-PDF-mode t)
  
  (add-hook 'LaTeX-mode-hook #'visual-line-mode)   ; Wrap lines nicely
  (add-hook 'LaTeX-mode-hook #'flyspell-mode)      ; Enable spellcheck
  (add-hook 'LaTeX-mode-hook #'LaTeX-math-mode)    ; Easy math input
  (add-hook 'LaTeX-mode-hook #'turn-on-reftex)     ; Cross-referencing
  (add-hook 'LaTeX-mode-hook #'TeX-source-correlate-mode) ; SyncTeX
  
  (setq TeX-source-correlate-start-server t)
  (setq TeX-source-correlate-mode t)
  (setq TeX-source-correlate-method 'synctex))

;; ----------------------------------------------------------------------
;;Keybingings

;;smex
(global-set-key (kbd "M-x") (lambda () (interactive) (smex)))

;;Multiple Cursors
(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C->") 'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this)

;;Autocomplete
(global-set-key (kbd "C-<tab>") 'company-complete)

;;Changing UI
(global-set-key (kbd "C-c <down>") (lambda () (interactive) (enlarge-window 2)))
(global-set-key (kbd "C-c <up>") (lambda () (interactive) (shrink-window 2)))
(global-set-key (kbd "C-c <left>") (lambda () (interactive) (shrink-window-horizontally 2)))
(global-set-key (kbd "C-c <right>") (lambda () (interactive) (enlarge-window-horizontally 2)))
(global-set-key (kbd "C-c C-<down>") (lambda () (interactive) (enlarge-window 2)))
(global-set-key (kbd "C-c C-<up>") (lambda () (interactive) (shrink-window 2)))
(global-set-key (kbd "C-c C-<left>") (lambda () (interactive) (shrink-window-horizontally 2)))
(global-set-key (kbd "C-c C-<right>") (lambda () (interactive) (enlarge-window-horizontally 2)))

(global-set-key (kbd "C-+") 'text-scale-increase)
(global-set-key (kbd "C-=") 'text-scale-decrease)

(when (not (eq 'display-graphic-p nil))
  (global-set-key (kbd "<C-wheel-up>") 'text-scale-increase)
  (global-set-key (kbd "<C-wheel-down>") 'text-scale-decrease))

;;Navigating
(global-set-key (kbd "M-n") (lambda () (interactive) (forward-paragraph)))
(global-set-key (kbd "M-p") (lambda () (interactive) (backward-paragraph)))
(global-set-key (kbd "C-x <down>") (lambda () (interactive) (end-of-buffer)))
(global-set-key (kbd "C-x <up>") (lambda () (interactive) (beginning-of-buffer)))

;;Misc
(global-set-key (kbd "C-c c") (lambda () (interactive) (find-file "~/.emacs")))
(global-set-key (kbd "C-c e") (lambda () (interactive) (my/toggle-evil)))
(global-set-key (kbd "C-c r") (lambda () (interactive) (recentf-open-files)))
(global-set-key (kbd "C-c o") (lambda () (interactive) (my/toggle-overwrite-mode)))
(global-set-key (kbd "C-c z") (lambda () (interactive) (zone-tmux-clock-preview)))
(global-set-key (kbd "C-.") (lambda () (interactive) (duplicate-line)))
(global-set-key (kbd "M-,") (lambda () (interactive) (copy-from-above-command)))
(global-set-key (kbd "C-c t") (lambda () (interactive) (eww-list-bookmarks)))
(global-set-key (kbd "C-x C-b") (lambda () (interactive) (ibuffer)))
(global-set-key (kbd "C-c l") (lambda () (interactive) (my/toggle-line-numbers)))

;;-------------------------------------------------------------------------
;;System

(setq inhibit-splash-screen t)
(setq initial-scratch-message ;;nil
"\
;; ⠀ ⠀⠀⠀⠀⠀⠀⠀⠀⣀⣀⣄
;; ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⣿⣿⡀                      ⣠⣷⣦⣄
;; ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣶⣿⣿⣿⣿⠏
;; ⠀⠀⠀⣠⣶⣤⣀⣀⣠⣼⣿⠿⠛⠋⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠙⠛⠿⣿⣿⣿⡟
;; ⠀⠀⣰⣿⣿⣿⣿⣿⡿⠋⣡⡴⠞⠛⠋⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠙⠛⠳⢦⣄⠙⢿⣷⣀
;; ⠀⠀⠈⠙⢿⣿⣿⠟⢠⡾⠁⠀<==> Welcome to the <==> ⠈⢷⡄⠻⣿⣿⣿⣿⣿⡆
;; ⠀⠀⠀⠀⠈⣿⡟⠀⣾⠁⠀⠀╦ ╦┌─┐┬─┐┬┌─┌─┐┬ ┬┌─┐┌─┐   ⢿⡀⢻⣿⣿⣿⣿⣷
;; ⠀⠀⠀⢀⣼⣿⡇⢸⡇⠀⠀⠀║║║│ │├┬┘├┴┐└─┐├─┤│ │├─┘   ⢸⡇⢸⣿⡿⠋
;; ⠀⢶⣾⣿⣿⣿⣧⠀⣷⠀⠀⠀╚╩╝└─┘┴└─┴ ┴└─┘┴ ┴└─┘┴    ⠀⣼⠁⣸⣿⡀
;; ⠀⠸⣿⣿⣿⣿⣿⣆⠘⣧⡀ <======================> ⢀⣼⠃⣰⣿⣿⣷⣄
;; ⠀⠀⠉⠀ ⠀⠀⠙⢿⣷⣌⠛⠶⣤⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣤⡴⠛⣡⣾⣿⣿⣿⣿⣿⡟
;; ⠀⠀⠀⠀ ⠀⠀ ⠀⢸⣿⣿⣷⣦⣄⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣠⣴⣾⡿⠛⠋⠛⠻⢿⠏
;; ⠀⠀⠀⠀ ⠀ ⠀⣠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
;; ⠀⠀⠀⠀   ⠀⠈⠛⠿⣿⠏                    ⠙⣿⣿⣿⣿⡄
;; ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀                        ⠙⠛⠋⠉

")

;;(setq use-short-answers t)
(setq confirm-kill-emacs 'yes-or-no-p)
(setq display-time-24hr-format t)
(setq calendar-week-start-day 1) ;;sunday = 0
(setq make-backup-files nil)
(setq auto-save-default nil)
(setq ring-bell-function 'ignore)
(setq visible-bell t)
;;(setq debug-on-error t)

(setq custom-file "~/.emacs.d/ecustom.el")
(put 'upcase-region 'disabled nil)
(put 'downcase-region 'disabled nil)
(add-hook 'find-file-hook #'my/def_read_only)