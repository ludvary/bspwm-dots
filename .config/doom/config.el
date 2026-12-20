;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
(setq doom-font (font-spec :family "JetBrainsMono Nerd Font" :size 16)
      doom-variable-pitch-font (font-spec :family "JetBrainsMono Nerd Font" :size 16)
      doom-big-font (font-spec :family "JetBrainsMono Nerd Font" :size 20)
      doom-symbol-font (font-spec :family "JetBrainsMono Nerd Font" :size 16)
      doom-serif-font (font-spec :family "JetBrainsMono Nerd Font" :size 16))

;; (setq doom-font (font-spec :family "Maple Mono NF" :size 18)
;;       doom-variable-pitch-font (font-spec :family "JetBrainsMono Nerd Font" :size 18)
;;       doom-big-font (font-spec :family "JetBrainsMono Nerd Font " :size 22)
;;       doom-symbol-font (font-spec :family "Maple Mono NF " :size 18)
;;       doom-serif-font (font-spec :family "JetBrainsMono Nerd Font" :size 18))

;; Emacs server, so Zathura (and anything else) can talk to Emacs via emacsclient
(require 'server)
(unless (server-running-p)
  (server-start))

;; Remap 'Ctrl + /' to toggle comments
(map! :nv "C-/" #'evilnc-comment-or-uncomment-lines)
(map! :nv "C-_" #'evilnc-comment-or-uncomment-lines)
  

;; Enable Vim-style navigation in menus and pop-ups
(map! :map evil-motion-state-map
      "j" #'next-line
      "k" #'previous-line
      "h" #'backward-char
      "l" #'forward-char)


;; Enable company autocomplete
(add-hook 'sh-mode-hook 'company-mode)
(add-hook 'prog-mode-hook 'company-mode)

;; Add company-files backend for path completion
(after! company
  (add-to-list 'company-backends 'company-files))


(setenv "PATH" (concat "/usr/bin:" (getenv "PATH")))
(add-to-list 'exec-path "/usr/bin")

;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
;; (setq doom-theme 'doom-one)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type nil)

;; (setq hl-line-mode nil)
(after! hl-line
  (set-face-background 'hl-line nil))

;; (setq doom-theme 'doom-peacock)
;; (setq doom-theme 'doom-gruvbox)
;; (setq doom-theme 'ember)
(setq doom-theme 'vermeil-cream)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")

(setq mouse-wheel-scroll-amount '(0.07))
(setq mouse-wheel-progressive-speed nil)
(setq ring-bell-function 'ignore)

(setq confirm-kill-emacs nil)

;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.

;; lsp
;; (use-package! lsp-mode
;;   :ensure t
;;   :hook ((c-mode . lsp)
;; 	 (c++-mode . lsp)
;;          (lsp-mode . lsp-enable-which-key-integration))
;;   :commands lsp
;;   :config
;;   (setq lsp-keymap-prefix "C-c l")
;;   (define-key lsp-mode-map (kbd "C-c l") lsp-command-map)
;;   (setq lsp-file-watch-threshold 15000))

;; (use-package! lsp-ui
;;   :ensure t
;;   :commands (lsp-ui-mode)
;;   :config
;;   (setq lsp-ui-doc-enable nil)
;;   (setq lsp-ui-doc-delay 0.5)
;;   (define-key lsp-ui-mode-map [remap xref-find-definitions] #'lsp-ui-peek-find-definitions)
;;   (define-key lsp-ui-mode-map [remap xref-find-references] #'lsp-ui-peek-find-references)
;;   )

;; (use-package! lsp-ivy
;;   :ensure t
;;   :commands lsp-ivy-workspace-symbol)

;; (use-package! lsp-treemacs
;;   :ensure t
;;   :commands lsp-treemacs-errors-list)

;; ;; company
;; (use-package! company
;;   :ensure t
;;   :bind ("M-/" . company-complete-common-or-cycle) ;; overwritten by flyspell
;;   :init (add-hook 'after-init-hook 'global-company-mode)
;;   :config
;;   (setq company-show-numbers            t
;; 	company-minimum-prefix-length   1
;; 	company-idle-delay              0.5
;; 	company-backends
;; 	'((company-files          ; files & directory
;; 	   company-keywords       ; keywords
;; 	   company-capf           ; what is this?
;; 	   company-yasnippet)
;; 	  (company-abbrev company-dabbrev))))

;; (use-package! company-box
;;   :ensure t
;;   :after company
;;   :hook (company-mode . company-box-mode))

;; ;; flycheck
;; (use-package! flycheck

;;   :ensure t
;;   :init (global-flycheck-mode)
;;   :config
;;   (setq flycheck-emacs-lisp-load-path 'inherit)
;;   (setq flycheck-display-errors-function
;; 	#'flycheck-display-error-messages-unless-error-list)

;;   (setq flycheck-indication-mode nil))

;; ;; (use-package! flycheck-pos-tip
;; ;;   :ensure t
;; ;;   :after flycheck
;; ;;   :config
;; ;;   (flycheck-pos-tip-mode))

;; (use-package! ccls
;;   :ensure t
;;   :config
;;   :hook ((c-mode c++-mode objc-mode cuda-mode) .
;;          (lambda () (require 'ccls) (lsp)))
;;   (setq ccls-executable "/usr/local/bin/ccls")
;;   (setq ccls-initialization-options
;; 	'(:index (:comments 2) :completion (:detailedLabel t)))
;;   )

;; (use-package! srefactor
;;   :ensure t
;;   :config
;;   (semantic-mode 1)
;;   (define-key c-mode-map (kbd "M-RET") 'srefactor-refactor-at-point)
;;   (define-key c++-mode-map (kbd "M-RET") 'srefactor-refactor-at-point)
;;   )

;; (use-package! auctex-latexmk
;;   :after latex
;;   :config
;;   (auctex-latexmk-setup))

;; Comment tags: bold + tinted background, only inside comments and strings
(after! hl-todo
  (setq hl-todo-keyword-faces
        '(
          ("NOTE"        . (:foreground "#a0cae7" :background "#293034" :weight bold))
          ("TODO"        . (:foreground "#a0cae7" :background "#293034" :weight bold))
          ("BUG"         . (:foreground "#ff6347" :background "#3a1d17" :weight bold))
          ("FIX"         . (:foreground "#f7a062" :background "#39281c" :weight bold))
          ("FIXME"       . (:foreground "#f7a062" :background "#39281c" :weight bold))
          ("VERIFY"      . (:foreground "#f0e2a9" :background "#383429" :weight bold))
          ("CHECK"       . (:foreground "#f0e2a9" :background "#383429" :weight bold))
          ("PERF"        . (:foreground "#b0af6f" :background "#2c2b1f" :weight bold))
          ("PERFORMANCE" . (:foreground "#b0af6f" :background "#2c2b1f" :weight bold)))))

;;; ---------------------------------------------------------------------------
;;; LaTeX: compile with latexmk on every save, view in Zathura, SyncTeX both ways
;;;
;;; Every save runs the equivalent of
;;;   latexmk -pdf -synctex=1 -interaction=nonstopmode -file-line-error -shell-escape FILE
;;; so you no longer need latexmk -pvc in a terminal.
;;;   C-c C-v      jump from the cursor to the same spot in Zathura
;;;   Ctrl+click   in Zathura jumps back here (needs zathurarc set up)
;;;   C-c C-l      show the latexmk output if something breaks
;;;   C-c `        jump to the next LaTeX error

(use-package! auctex-latexmk
  :after latex
  :init
  ;; Use TeX-PDF-mode to decide on -pdf
  (setq auctex-latexmk-inherit-TeX-PDF-mode t)
  :config
  (auctex-latexmk-setup))

(after! tex
  (setq TeX-PDF-mode t                          ; -> latexmk -pdf
        TeX-source-correlate-method 'synctex
        TeX-source-correlate-start-server t
        TeX-view-program-selection '((output-pdf "Zathura"))
        TeX-save-query nil
        TeX-show-compilation nil))              ; don't pop up the log on every save

(defun +my/latex-compile-on-save-h ()
  "Run LatexMk on the master file.
If a previous run is still going, kill it and start over so the PDF
always reflects the latest save."
  (let ((TeX-kill-process-without-query t))
    (TeX-command "LatexMk" #'TeX-master-file -1)))

(add-hook! 'LaTeX-mode-hook
  (defun +my/latex-setup-h ()
    (TeX-source-correlate-mode 1)                       ; -> -synctex=1
    (setq-local TeX-command-default "LatexMk")
    (setq-local TeX-command-extra-options "-shell-escape")
    (add-hook 'after-save-hook #'+my/latex-compile-on-save-h nil t)))


(after! company
  ;; Enable file path completion in LaTeX
  (add-hook 'LaTeX-mode-hook
            (lambda ()
              (setq-local company-backends
                          '((company-files
                             company-dabbrev
                             company-yasnippet
                             company-ispell
                             company-capf))))))



(add-hook 'julia-mode-hook #'lsp!)   ;; <- IMPORTANT
(setq lsp-julia-command "/home/ludvary/.cargo/bin/julia")
(setq lsp-julia-default-environment "~/.julia/environments/v1.10")
(setq lsp-log-io t)
(setq lsp-julia-default-environment "~/.julia/environments/v1.10")

;; (add-to-list 'treesit-language-source-alist
;;              '(julia "https://github.com/tree-sitter/tree-sitter-julia"))

;; (add-to-list 'major-mode-remap-alist
;;              '(julia-mode . julia-ts-mode))

;; (setq lsp-semantic-tokens-enable t)
;; (add-hook 'julia-ts-mode-hook #'rainbow-delimiters-mode)
;; (add-hook 'julia-ts-mode-hook #'highlight-numbers-mode)
;; (after! darkroom
;;   (require 'darkroom))
(add-to-list 'custom-theme-load-path "~/.config/doom/themes/ember/")
(load-theme 'ember t)

(after! treesit
  (add-to-list 'treesit-language-source-alist
               '(typst "https://github.com/uben0/tree-sitter-typst")))

;; auto-install if missing
(unless (treesit-language-available-p 'typst)
  (treesit-install-language-grammar 'typst))

(require 'org)

(org-babel-do-load-languages
  'org-babel-load-languages
  '((python . t)
    (C . t)
    (shell . t)
    (js . t)
    (rust . t)
    )
  )
 
;; emacsclient (e.g. Zathura Ctrl+click): reuse a window already showing the file, in any frame
(setq server-window
      (lambda (buf)
        (pop-to-buffer buf '((display-buffer-reuse-window display-buffer-same-window)
                             (reusable-frames . visible)))))

;; ---------------------------------------------------------------------------
;; Global indentation: 4 spaces everywhere
;; ---------------------------------------------------------------------------

(setq-default tab-width 4
              standard-indent 4
              indent-tabs-mode nil)

;; Programming modes
(setq-default c-basic-offset 4
              c-ts-mode-indent-offset 4
              js-indent-level 4
              typescript-indent-level 4
              python-indent-offset 4
              css-indent-offset 4
              sh-basic-offset 4
              ruby-indent-level 4
              rust-indent-offset 4)
