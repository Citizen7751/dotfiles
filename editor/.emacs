;; =============================================================================
;; THIS CONFIGURATION MUST BE COMPATIBLE WITH:
;; - GNU Emacs 28+
;; - Windows (GUI, CLI)
;; - Linux (GUI, CLI)

;; =============================================================================
;; Configuring variables, etc.

;; -----------------------------------------------------------------------------
;; Internal variables

(setq default-directory "~")
(setq custom-file "~/.emacs.d/ecustom.el")
(defconst my/emacs-config-file "~/.emacs")

;; .............................................................................
;; Package management

(setq package-check-signature nil)
(defvar my/pkg-allow-rare t)


;; .............................................................................
;; Look & feel

;; Open to change
(setq inhibit-splash-screen t)
(setq initial-scratch-message nil)
(setq display-time-default-load-average nil)
(setq display-time-24hr-format t)
(setq display-time-day-and-date t)
(setq display-time-mode t)
(display-time-mode 1)  ;; nil to remove the system load in the lower bar
(setq calendar-week-start-day 1) ;;sunday = 0
;;(which-key-mode)
;;(display-battery-mode)

(defconst my/curr-theme
      ;;'modus-vivendi
      'pleasent
      )

(setq-default display-line-numbers-type
              'absolute
              ;;'relative
              )


;; .............................................................................
;; Org Mode

(setq browse-url-browser-function
      #'browse-url-default-browser
      ;#'eww-browse-url
      )

;; Org Babel Execution commands
(setq org-babel-python-command "python3")

(setq org-babel-C-compiler (format "%s %s" ;;[Compilers] [Flags]
			  "gcc"
              ;;"tcc"
			  ;;"clang"
			  ;;"x86_64-w64-mingw32-gcc"
			  (format "%s %s %s"           ;;[Warnings] [Debug] [Release]
					  "-Wall -Wextra"
					  "-std=c17 -g"
					  "";"-s -O3"
					  )))


;; .............................................................................
;; Global keybinds

(defconst my/kyb-g-modus-toggle "C-c u"
  "Only defined when modus themes are set")

(defconst my/kyb-g-smex "M-x"
  "replaces `execute-extended-command'")

;; Multiple Cursors
(defconst my/kyb-g-mc-edit-lines     "C-S-c C-S-c")
(defconst my/kyb-g-mc-mark-next-like "C-c <right>")
(defconst my/kyb-g-mc-mark-prev-like "C-c <left>")
(defconst my/kyb-g-mc-mark-all-like  "C-S-<up>")

(defconst my/kyb-g-autocomplete "C-<tab>"
  "Company autocomplete")

;; Window Management
(defconst my/kyb-g-window-v-enlarge "C-c C-<down>")
(defconst my/kyb-g-window-v-shrink  "C-c C-<up>")
(defconst my/kyb-g-window-h-enlarge "C-c C-<right>")
(defconst my/kyb-g-window-h-shrink  "C-c C-<left>")
(defconst my/kyb-g-window-swap      "C-c o")

;; Navigating
(defconst my/kyb-g-paragraph-f "M-n")
(defconst my/kyb-g-paragraph-b "M-p")
(defconst my/kyb-g-buffer-end  "C-c <down>")
(defconst my/kyb-g-buffer-beg  "C-c <up>")
;; On laptops, the classic M-<, M-> shortcuts don't seem to work, probably
;; because of the hungarian layout... anyway, solved.

;; Misc
(defconst my/kyb-g-emacs-conf      "C-c c")
(defconst my/kyb-g-recentf         "C-c r")
(defconst my/kyb-g-org-agenda      "C-c a")
(defconst my/kyb-g-cmd-above       "M-,")
(defconst my/kyb-g-ibuffer         "C-x C-b")
(defconst my/kyb-g-line-num-toggle "C-c l")
(defconst my/kyb-g-shell-command   "C-c s")

;; GUI dependent
(if (display-graphic-p)
    (progn
      (defconst my/kyb-g-text-inc "<C-wheel-up>")    ;; Text scaling
      (defconst my/kyb-g-text-dec "<C-wheel-down>")
      (defconst my/kyb-g-line-dup "C-."))            ;; Line duplicating
  (progn
    (defconst my/kyb-g-text-inc "C-+")
    (defconst my/kyb-g-text-dec "C-=")
    (defconst my/kyb-g-line-dup "C-c .")))

;; .............................................................................
;; Local keybinds

(defconst my/kyb-l-cmode-save        "C-x C-s")
(defconst my/kyb-l-cmode-jdc-comment "C-c m")
(defconst my/kyb-l-cmode-cp-start    "C-c g")
(defconst my/kyb-l-org-export-ical   "C-c e")
(defconst my/kyb-l-link-in-eww       "C-c t")

;; -----------------------------------------------------------------------------
;; External files and variables

;; .............................................................................
;; Eshell

(defconst my/eshell-aliases-update-file nil
  "Allows .emacs.d/eshell/alias to be overwritten with `my/eshell-aliases' on
every evaluation of .emacs.")

(defconst my/eshell-aliases
  '(
    ("l"   "ls")
    ("la"  "ls -la")
    ("ll"  "ls -l")
    ("c"   "clear-scrollback")
    ("cls" "clear-scrollback")
    ("e"   "exit")
    ("q"   "exit")
    ))


;; =============================================================================
;; End of Config part
;; =============================================================================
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


;; =============================================================================
;; Utils & useful functions

(defun my/def_read_only ()
  (read-only-mode 1))

(add-hook 'find-file-hook #'my/def_read_only)


(defun my/file-remove-cr ()
  (interactive)
  (save-excursion
    (goto-char (point-min))
    (while (search-forward "\r" nil t)
      (replace-match ""))))


(defvar my/is-ln-on nil)

(defun my/toggle-line-numbers ()
  (interactive)
    (if (eq my/is-ln-on nil)
        (progn
          (display-line-numbers-mode 1)
          (setq my/is-ln-on t))
      (progn
        (display-line-numbers-mode 0)
        (setq my/is-ln-on nil))))


(defun my/duplicate-line ()
  (interactive)
  (let* ((column (- (point) (line-beginning-position)))
         (line (buffer-substring-no-properties
                (line-beginning-position)
                (line-end-position))))
    (end-of-line)
    (newline)
    (insert line)
    (beginning-of-line)
    (forward-char column)))


;; =============================================================================
;; Package handling

(require 'package)
(add-to-list 'package-archives
	     '("melpa" . "https://melpa.org/packages/"))

(package-initialize)

(defvar my/pkg-is-up-to-date nil)

(defun my/pkg-refresh-all ()
  (unless my/pkg-is-up-to-date
    (package-refresh-contents)
    (setq my/pkg-is-up-to-date t)))

(defun my/pkg-use (pkg)
  (unless (package-installed-p pkg)
    (my/pkg-refresh-all)
    (package-install pkg)))

(defun my/pkg-use-rare (pkg)
  (when my/pkg-allow-rare
      (my/pkg-use pkg)))


;; Always needed
(my/pkg-use 'which-key)
(my/pkg-use 'smex)
(my/pkg-use 'multiple-cursors)
(my/pkg-use 'markdown-mode)
(my/pkg-use 'rainbow-mode)
(my/pkg-use 'company)

;; Rarely needed
(my/pkg-use-rare 'meow)
(my/pkg-use-rare 'nasm-mode)
(my/pkg-use-rare 'plantuml-mode)


;; =============================================================================
;; Package settings

;;IDO
(require 'ido)
(setq ido-enable-flex-matching t)
(setq ido-create-new-buffer 'always)
(setq-default confirm-nonexistent-file-or-buffer nil)
(ido-mode 1)
(ido-everywhere 1)


;;Company
(require 'company)
(setq company-dabbrev-other-buffers nil)
(setq company-dabbrev-downcase nil)
(setq company-minimum-prefix-length 1)
(global-company-mode)
;;(setq dabbrev-abbrev-char-regexp "[^[:space:]]+") ;;POSIX only


;; =============================================================================
;; External programs and files

;; -----------------------------------------------------------------------------
;; Synthing

;; these should rather be shell commands, not processes...

;; (defun my/syncthing-start ()
;;   "Starting synthing background process."
;;   (interactive)
;;   (start-process
;;    "Synthing Start"
;;    nil
;;    "<synthing exe path>"
;;    "--no-console"
;;    "--no-browser"))

;; (defun my/synthing-stop ())

;; (defun my/syncthing-open-ui ()
;;   "Open local Syncthing UI"
;;   (interactive)
;;   (start-process
;;    "Synthing UI"
;;    nil
;;    <browser path>
;;    "http://127.0.0.1:8384/"))


;; -----------------------------------------------------------------------------
;; Eshell aliases

(defun my/eshell-aliases-write ()
  "Creates the alias file for eshell if `my/eshell-aliases-update-file' is `t'.
If `/eshell/' doesn't exist, it will be created."
  (when (eq my/eshell-aliases-update-file t)
    
    (let* ((my/eshell-dir (expand-file-name "eshell" user-emacs-directory))
           (my/alias-file (expand-file-name "alias" my/eshell-dir)))

      (unless (file-directory-p my/eshell-dir)
        (make-directory my/eshell-dir t))

      (with-temp-file my/alias-file
        (dolist (alias my/eshell-aliases)
          (insert (format "alias %s %s\n"
                          (car alias)
                          (cadr alias))))))))

(my/eshell-aliases-write)

;; =============================================================================
;; Modes

;; -----------------------------------------------------------------------------
;; Programming Mode

(defun my/progmode ()
  (display-fill-column-indicator-mode 1)
  (display-line-numbers-mode 1)
  (electric-pair-mode 1)
  (electric-indent-mode nil)
  (setq-default fill-column 80)
  (setq-default indent-tabs-mode nil)
  (setq-default tab-width 4)
  ;;(setq c-basic-offset 4)
  (setq basic-offset 4))

(add-hook 'prog-mode-hook #'my/progmode)


;; .............................................................................
;; Emacs Lisp Mode

(defun my/emacs-lisp-mode ()
  (setq electric-pair-mode 1))

(add-hook 'emacs-lisp-mode #'my/emacs-lisp-mode)


;; .............................................................................
;; C Mode

(setq my/cmode-jdc-comment
"/**
 * @brief One-line summary.
 *
 * Optional longer explanation that may span
 * multiple lines.
 *
 * @param a First parameter.
 * @param b Second parameter.
 * @return Result of the operation.
 *
 * @note Additional information.
 * @warning Important caveat.
 */")

(setq my/cmode-cp-start "\
#include <stdio.h>\n
int main(int argc, char **argv)
{\n    \n    return 0;\n}")

(defun my/cmode-jdc-comment-insert ()
  "Inserts JavaDoc comment template into C sources."
  (interactive)
  (insert my/cmode-jdc-comment))

(defun my/cmode-cp-start-insert ()
  "Inserts template to start a C program."
  (interactive)
  (insert my/cmode-cp-start)
  (previous-line 2)
  (end-of-visual-line 1))

(defun my/csrc-save ()
  (interactive)
  (delete-trailing-whitespace)
  (save-buffer))

(defun my/c-mode ()
  (setq-default indent-tabs-mode nil)
  (setq-default tab-width 4)
  (setq c-basic-offset 4)
  (setq basic-offset 4)
  (setq c-electric-star-comments t)
  (setq c-fill-paragraphs t)

  (local-set-key (kbd my/kyb-l-cmode-save)
                 #'my/csrc-save)

  (local-set-key (kbd my/kyb-l-cmode-jdc-comment)
                 #'my/cmode-jdc-comment-insert)

  (local-set-key (kbd my/kyb-l-cmode-cp-start)   
                 #'my/cmode-cp-start-insert))

(add-hook 'c-mode-common-hook #'my/c-mode)


;; -----------------------------------------------------------------------------
;; Org Mode

(require 'ob-C)

(org-babel-do-load-languages
 'org-babel-load-languages
 '((emacs-lisp . t)
   (C . t)
   (python . t)))

(setq org-confirm-babel-evaluate nil)
(setq org-babel-C-verbose nil)
;;(add-to-list 'org-babel-tangle-lang-exts '("C" . "c"))

(defun my/org-open-link-eww ()
  (interactive)
  (let ((browse-url-handlers nil)
        (browse-url-default-handlers nil)
        (browse-url-browser-function #'eww-browse-url))
    (org-open-at-point)))

(defun my/org-mode ()
  (setq electric-pair-mode 1)
  (setq electric-indent-mode -1)
  (setq buffer-file-coding-system 'utf-8-unix)
  (local-set-key (kbd my/kyb-l-org-export-ical)
                 #'org-icalendar-export-agenda-files)
  (local-set-key (kbd my/kyb-l-link-in-eww)
                  #'my/org-open-link-eww)
  (display-fill-column-indicator-mode 1))

(dolist (hook '(org-mode-hook emacs-lisp-mode-hook))
  (add-hook hook
            (lambda ()
                (add-hook 'before-save-hook #'my/file-remove-cr nil t))))

(add-hook 'org-mode-hook #'my/org-mode)


;; =============================================================================
;; Keybingings

;; smex and menu
(global-set-key (kbd my/kyb-g-smex) #'smex)


;; Multiple Cursors
(global-set-key (kbd my/kyb-g-mc-edit-lines)     #'mc/edit-lines)
(global-set-key (kbd my/kyb-g-mc-mark-next-like) #'mc/mark-next-like-this)
(global-set-key (kbd my/kyb-g-mc-mark-prev-like) #'mc/mark-previous-like-this)
(global-set-key (kbd my/kyb-g-mc-mark-all-like)  #'mc/mark-all-like-this)


;; Autocomplete
(global-set-key (kbd my/kyb-g-autocomplete) #'company-complete)


;; Window Management
(global-set-key (kbd my/kyb-g-window-v-enlarge)
                (lambda () (interactive)
                  (enlarge-window 2)))

(global-set-key (kbd my/kyb-g-window-v-shrink)
                (lambda () (interactive)
                  (shrink-window 2)))

(global-set-key (kbd my/kyb-g-window-h-enlarge)
                (lambda () (interactive)
                  (enlarge-window-horizontally 2)))

(global-set-key (kbd my/kyb-g-window-h-shrink)
                (lambda () (interactive)
                  (shrink-window-horizontally 2)))

(global-set-key (kbd my/kyb-g-window-swap) #'window-swap-states)


;; Text scaling
(global-set-key (kbd my/kyb-g-text-inc) #'text-scale-increase)
(global-set-key (kbd my/kyb-g-text-dec) #'text-scale-decrease)


;; Navigating
(global-set-key (kbd my/kyb-g-paragraph-f) #'forward-paragraph)
(global-set-key (kbd my/kyb-g-paragraph-b) #'backward-paragraph)
(global-set-key (kbd my/kyb-g-buffer-end)  #'end-of-buffer)
(global-set-key (kbd my/kyb-g-buffer-beg)  #'beginning-of-buffer)


;; Misc
(global-set-key (kbd my/kyb-g-emacs-conf)
                (lambda () (interactive)
                  (find-file my/emacs-config-file)))

(global-set-key (kbd my/kyb-g-recentf)         #'recentf-open-files)
(global-set-key (kbd my/kyb-g-org-agenda)      #'org-agenda)
(global-set-key (kbd my/kyb-g-line-dup)        #'my/duplicate-line)
(global-set-key (kbd my/kyb-g-cmd-above)       #'copy-from-above-command)
(global-set-key (kbd my/kyb-g-ibuffer)         #'ibuffer)
(global-set-key (kbd my/kyb-g-line-num-toggle) #'my/toggle-line-numbers)
(global-set-key (kbd my/kyb-g-shell-command)   #'shell-command)

;; =============================================================================
;; Theme

;; Created with ThemeCreator, https://github.com/mswift42/themecreator.

(when (display-graphic-p)

  (deftheme pleasent)
  (let ((class '((class color) (min-colors 89)))
        (fg1 "#d4d4d4")
        (fg2 "#c3c3c3")
        (fg3 "#b2b2b2")
        (fg4 "#a1a1a1")
        (fg6 "#dedede")
        (bg1 "#272621")
        (bg2 "#383733")
        (bg3 "#4a4945")
        (bg4 "#5b5a56")
        (builtin "#55DDCC")
        (keyword "#c8951e")
        (const   "#d4d4d4")
        (comment "#7e7e7e")
        (func    "#f8fc61")
        (str     "#B6AB46")
        (type    "#22FF22")
        (var     "#98fe0e")
        (selection "#000000")
        (warning   "#ff9292")
        (warning2  "#54d728")
	    ;;(orghead3  "#00FFCC")
        (unspec   (when (>= emacs-major-version 29) 'unspecified)))
    (custom-theme-set-faces
     'pleasent
     `(default ((,class (:background ,bg1 :foreground ,fg1))))
     `(font-lock-builtin-face ((,class (:foreground ,builtin))))
     `(font-lock-comment-face ((,class (:foreground ,comment))))
	 `(font-lock-negation-char-face ((,class (:foreground ,const))))
	 `(font-lock-reference-face ((,class (:foreground ,const))))
	 `(font-lock-constant-face ((,class (:foreground ,const))))
     `(font-lock-doc-face ((,class (:foreground ,comment))))
     `(font-lock-function-name-face ((,class (:foreground ,func ))))
     `(font-lock-keyword-face ((,class (:bold ,class :foreground ,keyword))))
     `(font-lock-string-face ((,class (:foreground ,str))))
     `(font-lock-type-face ((,class (:foreground ,type ))))
     `(font-lock-variable-name-face ((,class (:foreground ,var))))
     `(font-lock-warning-face ((,class (:foreground ,warning :background ,bg2))))
     `(term-color-black ((,class (:foreground ,fg2 :background ,unspec))))
     `(region ((,class (:background ,selection :foreground ,"#FFFFFF"))))
     ;;`(region ((,class (:background ,selection))))
     `(highlight ((,class (:foreground ,fg3 :background ,bg3))))
	 `(hl-line ((,class (:background  ,bg2))))
	 `(fringe ((,class (:background ,bg2 :foreground ,fg4))))
	 `(cursor ((,class (:background ,fg4))))
     `(isearch ((,class (:bold t :foreground ,warning :background ,bg3))))
     `(mode-line ((,class (:box (:line-width 1 :color nil) :bold t :foreground ,fg2 :background ,bg2))))
     `(mode-line-inactive ((,class (:box (:line-width 1 :color nil :style pressed-button) :foreground ,fg4 :background ,bg1 :weight normal))))
     `(mode-line-buffer-id ((,class (:bold t :foreground ,func :background ,unspec))))
	 `(mode-line-highlight ((,class (:foreground ,keyword :box nil :weight bold))))
     `(mode-line-emphasis ((,class (:foreground ,fg1))))
	 `(vertical-border ((,class (:foreground ,fg3))))
     `(minibuffer-prompt ((,class (:bold t :foreground ,keyword))))
     `(default-italic ((,class (:italic t))))
	 `(link ((,class (:foreground ,const :underline t))))
	 `(org-code ((,class (:foreground ,fg2))))
	 `(org-hide ((,class (:foreground ,fg4))))
     `(org-level-1 ((,class (:bold t :foreground ,func :height 1.1))))
     `(org-level-2 ((,class (:bold t :foreground ,builtin))))
     `(org-level-3 ((,class (:bold t :foreground ,str))))
     `(org-level-4 ((,class (:bold t :foreground ,warning2))))
     `(org-date ((,class (:underline t :foreground ,var) )))
     `(org-footnote  ((,class (:underline t :foreground ,fg4))))
     `(org-link ((,class (:underline t :foreground ,var ))))
     `(org-special-keyword ((,class (:foreground ,func))))
     `(org-block ((,class (:foreground ,var))))
     `(org-quote ((,class (:inherit org-block :slant italic))))
     `(org-verse ((,class (:inherit org-block :slant italic))))
     `(org-todo ((,class (:box (:line-width 1 :color ,fg3) :foreground ,keyword :bold t))))
     `(org-done ((,class (:box (:line-width 1 :color ,bg3) :bold t :foreground ,bg4))))
     `(org-warning ((,class (:underline t :foreground ,warning))))
     `(org-agenda-structure ((,class (:weight bold :foreground ,fg3 :box (:color ,fg4) :background ,bg3))))
     `(org-agenda-date ((,class (:foreground ,var :height 1.1 ))))
     `(org-agenda-date-weekend ((,class (:weight normal :foreground ,fg4))))
     `(org-agenda-date-today ((,class (:weight bold :foreground ,keyword :height 1.4))))
     `(org-agenda-done ((,class (:foreground ,bg4))))
	 `(org-scheduled ((,class (:foreground ,type))))
     `(org-scheduled-today ((,class (:foreground ,func :weight bold :height 1.2))))
	 `(org-ellipsis ((,class (:foreground ,builtin))))
	 `(org-verbatim ((,class (:foreground ,fg4))))
     `(org-document-info-keyword ((,class (:foreground ,func))))
	 `(font-latex-bold-face ((,class (:foreground ,type))))
	 `(font-latex-italic-face ((,class (:foreground ,var :italic t))))
	 `(font-latex-string-face ((,class (:foreground ,str))))
	 `(font-latex-match-reference-keywords ((,class (:foreground ,const))))
	 `(font-latex-match-variable-keywords ((,class (:foreground ,var))))
	 `(ido-only-match ((,class (:foreground ,warning))))
	 `(org-sexp-date ((,class (:foreground ,fg4))))
	 `(ido-first-match ((,class (:foreground ,keyword :bold t))))
     `(ivy-current-match ((,class (:foreground ,fg3 :inherit highlight :underline t))))
	 `(gnus-header-content ((,class (:foreground ,keyword))))
	 `(gnus-header-from ((,class (:foreground ,var))))
	 `(gnus-header-name ((,class (:foreground ,type))))
	 `(gnus-header-subject ((,class (:foreground ,func :bold t))))
	 `(mu4e-view-url-number-face ((,class (:foreground ,type))))
	 `(mu4e-cited-1-face ((,class (:foreground ,fg2))))
	 `(mu4e-cited-7-face ((,class (:foreground ,fg3))))
	 `(mu4e-header-marks-face ((,class (:foreground ,type))))
	 `(ffap ((,class (:foreground ,fg4))))
	 `(js2-private-function-call ((,class (:foreground ,const))))
	 `(js2-jsdoc-html-tag-delimiter ((,class (:foreground ,str))))
	 `(js2-jsdoc-html-tag-name ((,class (:foreground ,var))))
	 `(js2-external-variable ((,class (:foreground ,type  ))))
     `(js2-function-param ((,class (:foreground ,const))))
     `(js2-jsdoc-value ((,class (:foreground ,str))))
     `(js2-private-member ((,class (:foreground ,fg3))))
     `(js3-warning-face ((,class (:underline ,keyword))))
     `(js3-error-face ((,class (:underline ,warning))))
     `(js3-external-variable-face ((,class (:foreground ,var))))
     `(js3-function-param-face ((,class (:foreground ,fg2))))
     `(js3-jsdoc-tag-face ((,class (:foreground ,keyword))))
     `(js3-instance-member-face ((,class (:foreground ,const))))
	 `(warning ((,class (:foreground ,warning))))
	 `(ac-completion-face ((,class (:underline t :foreground ,keyword))))
	 `(info-quoted-name ((,class (:foreground ,builtin))))
	 `(info-string ((,class (:foreground ,str))))
	 `(icompletep-determined ((,class :foreground ,builtin)))
     `(undo-tree-visualizer-current-face ((,class :foreground ,builtin)))
     `(undo-tree-visualizer-default-face ((,class :foreground ,fg2)))
     `(undo-tree-visualizer-unmodified-face ((,class :foreground ,var)))
     `(undo-tree-visualizer-register-face ((,class :foreground ,type)))
	 `(slime-repl-inputed-output-face ((,class (:foreground ,type))))
     `(trailing-whitespace ((,class :foreground ,unspec :background ,warning)))
     `(rainbow-delimiters-depth-1-face ((,class :foreground ,fg1)))
     `(rainbow-delimiters-depth-2-face ((,class :foreground ,type)))
     `(rainbow-delimiters-depth-3-face ((,class :foreground ,var)))
     `(rainbow-delimiters-depth-4-face ((,class :foreground ,const)))
     `(rainbow-delimiters-depth-5-face ((,class :foreground ,keyword)))
     `(rainbow-delimiters-depth-6-face ((,class :foreground ,fg1)))
     `(rainbow-delimiters-depth-7-face ((,class :foreground ,type)))
     `(rainbow-delimiters-depth-8-face ((,class :foreground ,var)))
     `(magit-item-highlight ((,class :background ,bg3)))
     `(magit-section-heading        ((,class (:foreground ,keyword :weight bold))))
     `(magit-hunk-heading           ((,class (:background ,bg3))))
     `(magit-section-highlight      ((,class (:background ,bg2))))
     `(magit-hunk-heading-highlight ((,class (:background ,bg3))))
     `(magit-diff-context-highlight ((,class (:background ,bg3 :foreground ,fg3))))
     `(magit-diffstat-added   ((,class (:foreground ,type))))
     `(magit-diffstat-removed ((,class (:foreground ,var))))
     `(magit-process-ok ((,class (:foreground ,func :weight bold))))
     `(magit-process-ng ((,class (:foreground ,warning :weight bold))))
     `(magit-branch ((,class (:foreground ,const :weight bold))))
     `(magit-log-author ((,class (:foreground ,fg3))))
     `(magit-hash ((,class (:foreground ,fg2))))
     `(magit-diff-file-header ((,class (:foreground ,fg2 :background ,bg3))))
     `(lazy-highlight ((,class (:foreground ,fg2 :background ,bg3))))
     `(term ((,class (:foreground ,fg1 :background ,bg1))))
     `(term-color-black ((,class (:foreground ,bg3 :background ,bg3))))
     `(term-color-blue ((,class (:foreground ,func :background ,func))))
     `(term-color-red ((,class (:foreground ,keyword :background ,bg3))))
     `(term-color-green ((,class (:foreground ,type :background ,bg3))))
     `(term-color-yellow ((,class (:foreground ,var :background ,var))))
     `(term-color-magenta ((,class (:foreground ,builtin :background ,builtin))))
     `(term-color-cyan ((,class (:foreground ,str :background ,str))))
     `(term-color-white ((,class (:foreground ,fg2 :background ,fg2))))
     `(rainbow-delimiters-unmatched-face ((,class :foreground ,warning)))
     `(helm-header ((,class (:foreground ,fg2 :background ,bg1 :underline nil :box nil))))
     `(helm-source-header ((,class (:foreground ,keyword :background ,bg1 :underline nil :weight bold))))
     `(helm-selection ((,class (:background ,bg2 :underline nil))))
     `(helm-selection-line ((,class (:background ,bg2))))
     `(helm-visible-mark ((,class (:foreground ,bg1 :background ,bg3))))
     `(helm-candidate-number ((,class (:foreground ,bg1 :background ,fg1))))
     `(helm-separator ((,class (:foreground ,type :background ,bg1))))
     `(helm-time-zone-current ((,class (:foreground ,builtin :background ,bg1))))
     `(helm-time-zone-home ((,class (:foreground ,type :background ,bg1))))
     `(helm-buffer-not-saved ((,class (:foreground ,type :background ,bg1))))
     `(helm-buffer-process ((,class (:foreground ,builtin :background ,bg1))))
     `(helm-buffer-saved-out ((,class (:foreground ,fg1 :background ,bg1))))
     `(helm-buffer-size ((,class (:foreground ,fg1 :background ,bg1))))
     `(helm-ff-directory ((,class (:foreground ,func :background ,bg1 :weight bold))))
     `(helm-ff-file ((,class (:foreground ,fg1 :background ,bg1 :weight normal))))
     `(helm-ff-executable ((,class (:foreground ,var :background ,bg1 :weight normal))))
     `(helm-ff-invalid-symlink ((,class (:foreground ,warning2 :background ,bg1 :weight bold))))
     `(helm-ff-symlink ((,class (:foreground ,keyword :background ,bg1 :weight bold))))
     `(helm-ff-prefix ((,class (:foreground ,bg1 :background ,keyword :weight normal))))
     `(helm-grep-cmd-line ((,class (:foreground ,fg1 :background ,bg1))))
     `(helm-grep-file ((,class (:foreground ,fg1 :background ,bg1))))
     `(helm-grep-finish ((,class (:foreground ,fg2 :background ,bg1))))
     `(helm-grep-lineno ((,class (:foreground ,fg1 :background ,bg1))))
     `(helm-grep-match ((,class (:foreground ,unspec :background ,unspec :inherit helm-match))))
     `(helm-grep-running ((,class (:foreground ,func :background ,bg1))))
     `(helm-moccur-buffer ((,class (:foreground ,func :background ,bg1))))
     `(helm-source-go-package-godoc-description ((,class (:foreground ,str))))
     `(helm-bookmark-w3m ((,class (:foreground ,type))))
     `(company-echo-common ((,class (:foreground ,bg1 :background ,fg1))))
     `(company-preview ((,class (:background ,bg1 :foreground ,var))))
     `(company-preview-common ((,class (:foreground ,bg2 :foreground ,fg3))))
     `(company-preview-search ((,class (:foreground ,type :background ,bg1))))
     `(company-scrollbar-bg ((,class (:background ,bg3))))
     `(company-scrollbar-fg ((,class (:foreground ,keyword))))
     `(company-tooltip ((,class (:foreground ,fg2 :background ,bg2 :bold t))))
     `(company-tooltop-annotation ((,class (:foreground ,const))))
     `(company-tooltip-common ((,class ( :foreground ,fg3))))
     `(company-tooltip-common-selection ((,class (:foreground ,str))))
     `(company-tooltip-mouse ((,class (:inherit highlight))))
     `(company-tooltip-selection ((,class (:background ,bg3 :foreground ,fg3))))
     `(company-template-field ((,class (:inherit region))))
     `(web-mode-builtin-face ((,class (:inherit ,font-lock-builtin-face))))
     `(web-mode-comment-face ((,class (:inherit ,font-lock-comment-face))))
     `(web-mode-constant-face ((,class (:inherit ,font-lock-constant-face))))
     `(web-mode-keyword-face ((,class (:foreground ,keyword))))
     `(web-mode-doctype-face ((,class (:inherit ,font-lock-comment-face))))
     `(web-mode-function-name-face ((,class (:inherit ,font-lock-function-name-face))))
     `(web-mode-string-face ((,class (:foreground ,str))))
     `(web-mode-type-face ((,class (:inherit ,font-lock-type-face))))
     `(web-mode-html-attr-name-face ((,class (:foreground ,func))))
     `(web-mode-html-attr-value-face ((,class (:foreground ,keyword))))
     `(web-mode-warning-face ((,class (:inherit ,font-lock-warning-face))))
     `(web-mode-html-tag-face ((,class (:foreground ,builtin))))
     `(jde-java-font-lock-package-face ((t (:foreground ,var))))
     `(jde-java-font-lock-public-face ((t (:foreground ,keyword))))
     `(jde-java-font-lock-private-face ((t (:foreground ,keyword))))
     `(jde-java-font-lock-constant-face ((t (:foreground ,const))))
     `(jde-java-font-lock-modifier-face ((t (:foreground ,fg2))))
     `(jde-jave-font-lock-protected-face ((t (:foreground ,keyword))))
     `(jde-java-font-lock-number-face ((t (:foreground ,var))))
     `(yas-field-highlight-face ((t (:background ,selection))))

     ;;IDO
     `(ido-first-match ((t (:foreground ,builtin :weight bold))))
     `(ido-only-match ((t (:foreground ,func :weight bold))))
     `(ido-subdir ((t (:foreground ,str :weight bold))))
     )


    ;; Legacy
    (if (< emacs-major-version 22)
        (custom-theme-set-faces
         'pleasent
         ;;                          obsoleted in 22.1, removed 2016
         `(show-paren-match-face ((,class (:background ,warning)))))
      (custom-theme-set-faces
       'pleasent
       `(show-paren-match ((,class (:foreground ,bg1 :background ,str))))
       `(show-paren-mismatch ((,class (:foreground ,bg1
                                                   :background ,warning))))))
    ;; emacs >= 26.1
    (when (>= emacs-major-version 26)
      (custom-theme-set-faces
       'pleasent
       `(line-number ((t (:inherit fringe))))
       `(line-number-current-line ((t (:inherit fringe :foreground ,fg6
                                                :weight bold))))))

    ;; emacs >= 27.1
    (when (>= emacs-major-version 27)
      (custom-theme-set-faces
       'pleasent
       `(tab-line              ((,class (:background ,bg2 :foreground ,fg4))))
       `(tab-line-tab          ((,class (:inherit tab-line))))
       `(tab-line-tab-inactive ((,class (:background ,bg2 :foreground ,fg4))))
       `(tab-line-tab-current  ((,class (:background ,bg1 :foreground ,fg1))))
       `(tab-line-highlight    ((,class (:background ,bg1 :foreground ,fg2))))))
    (when (>= emacs-major-version 28)
      (custom-theme-set-faces
       'pleasent
       `(line-number ((t (:inherit fringe))))
       `(line-number-current-line ((t (:inherit fringe :foreground ,fg6
                                                :weight bold))))))
    ;; emacs >= 27.1
    (when (>= emacs-major-version 27)
      (custom-theme-set-faces
       'pleasent
       `(tab-line              ((,class (:background ,bg2 :foreground ,fg4))))
       `(tab-line-tab          ((,class (:inherit tab-line))))
       `(tab-line-tab-inactive ((,class (:background ,bg2 :foreground ,fg4))))
       `(tab-line-tab-current  ((,class (:background ,bg1 :foreground ,fg1))))
       `(tab-line-highlight    ((,class (:background ,bg1 :foreground ,fg2))))))
    (when (>= emacs-major-version 28)
      (custom-theme-set-faces
       'pleasent
       `(tab-line-tab-modified ((,class (:foreground ,warning2
                                                     :weight bold))))))
    (when (boundp 'font-lock-regexp-face)
      (custom-theme-set-faces
       'pleasent
       `(font-lock-regexp-face ((,class (:inherit font-lock-string-face
                                                  :underline t))))))))


;; -----------------------------------------------------------------------------
;; Graphical Customization

(when (display-graphic-p)

  (if (eq my/curr-theme 'pleasent)
      (enable-theme my/curr-theme)
    (load-theme my/curr-theme))

  (when (eq my/curr-theme
            (or 'modus-vivendi
                'modus-operandi
                'modus-vivendi-tinted
                'modus-operandi-tinted
                'modus-vivendi-deuteranopia
                'modus-operandi-deuteranopia
                'modus-vivendi-tritanopia
                'modus-operandi-tritanopia))
        (global-set-key (kbd my/kyb-g-modus-toggle) #'modus-themes-toggle))

  (global-font-lock-mode t))


;; =============================================================================
;; Misc

(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(global-visual-line-mode t)
(setq column-number-mode t)
(recentf-mode t)
(setq-default electric-indent-mode nil)
(setq confirm-kill-emacs 'yes-or-no-p)
(setq make-backup-files nil)
(setq auto-save-default nil)
(setq ring-bell-function 'ignore)
(setq visible-bell t)
(setq debug-on-error t)

(put 'upcase-region 'disabled nil)
(put 'downcase-region 'disabled nil)
