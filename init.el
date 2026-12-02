;;; ...  -*- lexical-binding: t -*-
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;; el modules
(setq custom-file (locate-user-emacs-file "custom-vars.el"))
(load custom-file 'noerror 'nomessage)

(setq custom-file "~/.emacs.d/external/container.el")
(load custom-file ':noerror)

(setq custom-file "~/.emacs.d/extend/flyspell.el")
(load custom-file ':noerror)

(setq custom-file "~/.emacs.d/extend/org-mode.el")
(load custom-file ':noerror)

(setq custom-file "~/.emacs.d/extend/eww-conf.el")
(load custom-file ':noerror)

(setq custom-file "~/.emacs.d/external/consult.el")
(load custom-file ':noerror)

(setq custom-file "~/.emacs.d/extend/diredconf.el")
(load custom-file ':noerror)

(setq custom-file "~/.emacs.d/external/denote.el")
(load custom-file ':noerror)

(setq custom-file "~/.emacs.d/external/easysesh.el")
(load custom-file ':noerror)

;; i already use vertico and i kinda like it 
; (setq custom-file "~/.emacs.d/external/ivyconf.el")
; (load custom-file)

;; debated on whether or not to activate it 
(setq custom-file "~/.emacs.d/external/meowconf.el")
(load custom-file':noerror)

(setq custom-file "~/.emacs.d/external/colorscheme.el")
(load custom-file ':noerror)

;; my own changes to Emacs func's 
(setq custom-file "~/.emacs.d/extend/emacsconf.el")
(load custom-file ':noerror)

(setq custom-file "~/.emacs.d/external/anki.el")
(load custom-file ':noerror)

(setq custom-file "~/.emacs.d/external/hyperbole.el")
(load custom-file ':noerror)

;; modeline
;; (setq custom-file "~/.emacs.d/extend/modeline.el")
;; (load custom-file ':noerror)


;; QOL - Gathered from newcomers preset
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)
(recentf-mode 1)
(save-place-mode 1)
(setq compilation-ask-about-save nil)
(savehist-mode 1)
(setopt delete-selection-mode t)
(editorconfig-mode t ) ;relevant for group work and 
(indent-tabs-mode nil)

;; james cherti - making emacs more responsive 
(setopt show-paren-delay 0.05)
;(setopt treesit-font-lock-level 2) ; default 3 - can 
;(setopt fast-but-imprecise-scrolling t)
(setopt which-key-idle-delay 0.5)

;; tab-bar-mode has C-<tab> for quick switching between tabs/projects
(tab-bar-mode t)
(setopt tab-bar-show 1)
(setopt tab-bar-close-button-show nil)       ;; hide tab close / X button
;(setopt tab-bar-new-tab-choice "*dashboard*");; buffer to show in new tabs
;(setopt tab-bar-tab-hints t)                 ;; show tab numbers

;; auto closing brackets
(electric-pair-mode t)

(setq-default truncate-lines t)
(add-hook 'text-mode-hook #'visual-line-mode)

(setq read-process-output-max (* 4 1024 1024))

(setq-default cursor-in-non-selected-windows nil)
(setq highlight-nonselected-windows nil)

(setq save-interprogram-paste-before-kill t)

(setq kill-do-not-save-duplicates t)

(add-hook 'after-save-hook
	  #'executable-make-buffer-file-executable-if-script-p)

(setq reb-re-syntax 'string)

(setq history-length 15)
(savehist-mode 1)

(setq window-combination-resize t)

(setq use-package-enable-imenu-support t)

(setq switch-to-buffer-obey-display-actions t)

(setopt isearch-lazy-count t)

(global-auto-revert-mode t)
(setq global-auto-revert-non-file-buffers t)
(setq ido-enable-flex-matching t)
(setq ido-everywhere t)
(ido-mode 1)
(etags-regen-mode t)
(setq next-line-add-newlines t)

;; Make a whole list of custom keymaps 
;; TODO -
;; binds recompile to keymap

(unbind-key "C-q")
(dolist (map (list global-map))
  (keymap-set global-map "C-q r" #'recompile)
  (keymap-set global-map "C-q c" #'compile)
  (keymap-set global-map "C-q n" #'next-error)
  (keymap-set global-map "C-q e" #'eval-buffer)
  (keymap-set global-map "C-q f" #'ffap)
  (keymap-set global-map "C-q g" #'grep)
  )

;; commenting region
  (global-set-key [f9] 'comment-region)
  (global-set-key [f10] 'uncomment-region)

  
;; recommended structure for if i want different keybinds for different files C vs Rust
;; compile vs open up term and python - i guess


(global-set-key (kbd "<f1>") '5x5)

(defvar com-keymaps
  (let ((map (make-sparse-keymap)))
    (define-key map "s" 'shell)
    (define-key map "g" 'rgrep)
    map)
  "my keymap")

(use-package dashboard
  :ensure t
  :config
  (dashboard-setup-startup-hook)
  (setq dashboard-startup-banner "~/.emacs.d/splash/cat.txt")
  (setq dashboard-center-content t)
  (setq initial-buffer-choice 'dashboard-open) ;; infernal scratch-pad 
  (setq dashboard-vertically-center-content t)
  (setq dashboard-navigation-cycle t)
  (setq dashboard-heading-shorcut-format " [%s]")
  (setq dashboard-display-icons-p t)
  (setq dashboard-icon-type 'nerd-icons)
  (setq dashboard-items '((recents   . 5)
                          (bookmarks . 5)
                          (projects  . 5)
                          (agenda    . 5)
                          (registers . 5)))
  (setq dashboard-item-shortcuts '((recents   . "r")
                                    (bookmarks . "m")
                                    (projects  . "p")
                                    (agenda    . "a")
                                    (registers . "e")))
  (setq dashboard-startupify-list '(dashboard-insert-banner
                                    dashboard-insert-newline
                                    dashboard-insert-newline
                                    dashboard-insert-banner-title
                                    dashboard-insert-navigator
                                    dashboard-insert-newline
                                    dashboard-insert-init-info
                                    dashboard-insert-items
                                    dashboard-insert-newline
                                    dashboard-insert-footer)))



(set-frame-font "Iosevka")

(add-to-list 'default-frame-alist '(font ."Iosevka"))
(set-face-attribute 'default nil :font "Iosevka" :height 108)
(set-face-attribute 'fixed-pitch nil :family "Iosevka")


(when (member "Iosevka" (font-family-list))
  (set-face-attribute 'variable-pitch nil :family "Iosevka" :height 1.18))

(use-package nerd-icons
  :ensure t)

(use-package nerd-icons-completion
  :ensure t
  :after marginalia
  :config
  (add-hook 'marginalia-mode-hook #'nerd-icons-completion-marginalia-setup))

(use-package nerd-icons-dired
  :ensure t
  :hook
  (dired-mode . nerd-icons-dired-mode))

(use-package corfu
  :ensure t 
  :custom
      (corfu-auto t)
  (corfu-cycle t)                
  (corfu-auto-prefix 2)

  :init

  (global-corfu-mode)

  (corfu-history-mode)
  (corfu-popupinfo-mode)
  )

(use-package vertico
  :ensure t
  :init
  (vertico-mode 1)
  :custom
  (vertico-cycle t)            
  (vertico-count 15))          

(use-package marginalia
  :ensure t
  :bind (:map minibuffer-local-map
	      ("M-A" . marginalia-cycle))
  :init
  (marginalia-mode 1))

(use-package emacs
  :custom
  (completion-cycle-threshold 3)

  (tab-always-indent 'complete)

  (text-mode-ispell-word-completion nil)

  (read-extended-command-predicate #'command-completion-default-include-p))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles . (partial-completion))))))

(use-package which-key
  :ensure t
  :init (which-key-mode))

;; For Kanagawa
;; (use-package kanagawa-themes
;;   :ensure t
;;   :config
;;   (load-theme 'kanagawa-wave

;;(load-theme ')

; ef-themes 
;; (use-package ef-themes
;;   :ensure t
;;   :config
;;   (modus-themes-load-theme 'ef-arbutus))

;; when applying theme, disable previous ones, as it affects the loaded one
;(load-theme 'doom-homage-white)
;(load-theme 'gruber-darker)

;; (use-package hima-theme
;;   :ensure t
;;   :config
;;   (load-theme 'hima))

(use-package exec-path-from-shell
  :ensure t
  :if (memq window-system '(mac ns x))
  :config
  (exec-path-from-shell-initialize))

 (use-package eglot
  :ensure nil
  :hook ((c-mode      . eglot-ensure)
         (c-ts-mode   . eglot-ensure)
         (c++-mode    . eglot-ensure)
         (c++-ts-mode . eglot-ensure)
         (python-mode    . eglot-ensure)
         (python-ts-mode . eglot-ensure)
         (mhtml-mode  . eglot-ensure)
	 (nix-mode . eglot-ensure)
	 (nix-ts-mode . eglot-ensure)
	 (js-mode . subword-mode)
         (js-mode . electric-pair-mode)
         (js-mode . eglot-ensure)
         (js-mode . completion-preview-mode)
	 (typescript-mode . eglot-ensure)
	 (typescript-ts-mode . eglot-ensure)
	 (tsx-ts-mode . eglot-ensure)
	 (js-ts-mode . eglot-ensure)
         (html-ts-mode . eglot-ensure)
         (LaTeX-mode  . eglot-ensure)
 	 (typst-ts-mode . eglot-ensure)
         (markdown-ts-mode  . eglot-ensure)   
         (latex-mode  . eglot-ensure) 
         (qml-ts-mode . eglot-ensure)
	 (rust-mode . eglot-ensure)
	 (rust-ts-mode . eglot-ensure)
	 (yaml-ts-mode . eglot-ensure)
         (lua-ts-mode . eglot-ensure))

  
  :bind (:map eglot-mode-map
              ("C-c l r" . eglot-rename)
              ("C-c l a" . eglot-code-actions)
              ("C-c l f" . eglot-format))
  :config
  (add-hook 'before-save-hook
            (lambda () (when (eglot-managed-p) (eglot-format-buffer))))
  (add-to-list 'eglot-server-programs
               '((python-mode python-ts-mode) . ("pyright-langserver" "--stdio")))
  (add-to-list 'eglot-server-programs
               '((LaTeX-mode latex-mode) . ("texlab")))
  (add-to-list 'typescript-ts-mode-hook #'eglot-ensure)
  (add-to-list 'tsx-ts-mode-hook #'eglot-ensure)
  (add-to-list 'eglot-server-programs
	       '(qml-ts-mode  . ("qmlls6" "-E")))
	       (add-to-list 'treesit-language-source-alist
                '(typst "https://github.com/uben0/tree-sitter-typst"))
  (add-to-list 'eglot-server-programs
             '((html-ts-mode mhtml-mode) . ("vscode-html-language-server" "--stdio")))
  (add-to-list 'eglot-server-programs
               '((rust-mode rust-ts-mode) . ("rust-analyzer" :initializationOptions
                                             (:checkOnSave (:command "clippy")
                                              :cargo (:buildScripts (:enable t)))))))

(use-package typst-ts-mode
  :ensure
  :custom
  (typst-ts-watch-options "--open")
  (typst-ts-mode-grammar-location (expand-file-name "tree-sitter/libtree-sitter-typst.so" user-emacs-directory))
  (typst-ts-mode-enable-raw-blocks-highlight t)
  :config  
  (keymap-set typst-ts-mode-map "C-c C-c" #'typst-ts-tmenu))



(use-package treesit-auto
  :ensure t
  :custom
  (treesit-auto-install 'prompt)
  :config
  (treesit-auto-add-to-auto-mode-alist 'all)
  (global-treesit-auto-mode))



;; nixd 
(add-hook 'prog-mode-hook
          (lambda ()
            (add-hook 'before-save-hook 'eglot-format nil t)))

(with-eval-after-load 'eglot
  (dolist (mode '((nix-mode . ("nixd"))))
    (add-to-list 'eglot-server-programs mode)))

;; Rust mode - might consider moving to treesit mode for slightly faster performance
(add-hook 'rust-mode-hook
          (lambda () (setq indent-tabs-mode nil)))
(setq rust-format-on-save t)
(add-hook 'rust-mode-hook
          (lambda () (prettify-symbols-mode)))

(use-package rust-mode
  :ensure t
  :mode "\\.rs\\'"
  :custom
  (rust-format-on-save t)        ;; Format with rustfmt automatically
  :hook
  (rust-mode . eglot-ensure))



(use-package markdown-mode
  :ensure t
  :mode ("\\.md\\'" . markdown-mode) 
  :init (setq markdown-command "multimarkdown") 
  :bind (:map markdown-mode-map
	      ("C-c C-e" . markdown-do))
  :config
  (setq markdown-header-scaling t) 
  (setq markdown-italic-underscore t)) 

(use-package pet
  :ensure t
  :hook (python-base-mode . pet-mode))

(projectile-mode +1)
(define-key projectile-mode-map (kbd "C-c p") 'projectile-command-map)
(setq projectile-project-search-path '("~/UNI/" "~/c_projects/" "~/cpp_projects/" "~/UNI/DeepLearning/" "~/.config/home-manager/" "~/rococo/"))
				       
(use-package avy			
  :ensure t
  :bind
  ;; changed from defualt because of pc issues of C-; not working - maybe terminal
  ("C-z" . avy-goto-char-timer)		
  ("M-g g" . avy-goto-line)
  ("M-g w" . avy-goto-word-1)

  :config
  (setq avy-all-windows t)
  
  (setq avy-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l)))

(setq dired-listing-switches "-alh")

(use-package cape
  :bind ("C-c p" . cape-prefix-map)

  :init
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file)
  (add-hook 'completion-at-point-functions #'cape-elisp-block)
)

;; Quickshell
(add-to-list 'load-path "~/.emacs.d/site-lisp/qml-ts-mode")

(use-package qml-ts-mode
  :mode "\\.qml\\'"
  :hook (qml-ts-mode . (lambda ()
                         (setq-local electric-indent-chars '(?\n ?\( ?\) ?{ ?} ?\[ ?\] ?\; ?,)))))

(setq treesit-language-source-alist
      '((qmljs . ("https://github.com/yuja/tree-sitter-qmljs"))))

;; repeats keys
;; examples - C-x ooo , C-x uuu
(repeat-mode 1)
(setq repeat-exit-timeout 5)


;; elfeed
; (keymap-global-set "C-x w" #'elfeed)

(setq elfeed-feeds
      '("https://nullprogram.com/feed/"
        "https://planet.emacslife.com/atom.xml"
       	"https://www.abc.net.au/news/feed/1948/rss.xml"))

;; eradio emacs - for main pc, dont forget to change the audio channel to my headphones 
(use-package eradio
  :ensure t)

(global-set-key (kbd "C-c r p") 'eradio-play)
(global-set-key (kbd "C-c r s") 'eradio-stop)
(global-set-key (kbd "C-c r t") 'eradio-toggle)

(setq eradio-channels '(("def con - soma fm" . "https://somafm.com/defcon256.pls")          ;; electronica with defcon-speaker bumpers
                        ("metal - soma fm"   . "https://somafm.com/metal130.pls")
			("Groove Salad - soma fm" . "https://somafm.com/groovesalad2130.pls")
			("Bossa Beyond - some fm " . "https://somafm.com/bossa130.pls")
			("SF Police Scanner - soma fm" . "https://somafm.com/scanner130.pls")
			("Drone Zone - soma fm" . "https://somafm.com/dronezone130.pls")
			("Indie Pop Rocks! - soma fm" . "https://somafm.com/indiepop130.pls")
			("Soma fm specials - soma fm" . "https://somafm.com/specials130.pls")
			("Lush - soma fm" . "https://somafm.com/lush130.pls")			
			))

;; radio 
(customize-set-variable
 'radio-command
 '("mpv" "--terminal=no" "--video=no" :url))

(customize-set-variable
 'radio-stations-alist
 '(("First station" . "https://example.com/first.aac")
   ("Second station" . "https://example.com/second.aac")))

(require 'multiple-cursors)
(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C->") 'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this)

;; would open up alongside dashboard
(with-eval-after-load 'desktop
  (add-to-list 'desktop-files-not-to-open "\\.viminfo\\'"))

(with-eval-after-load 'recentf
  (add-to-list 'recentf-exclude ".*viminfo.*"))

(use-package direnv
  :ensure t
  :config
  (direnv-mode)
  )

(use-package envrc
  :hook (after-init . envrc-global-mode))

; proxmox - /ssh:root@pve(can put ip)|pct:101:
(with-eval-after-load 'tramp
  (add-to-list 'tramp-methods
    '("pct"
      (tramp-login-program "pct")
      (tramp-login-args (("exec") ("%h") ("--") ("%l")))
      (tramp-remote-shell "/bin/sh")
      (tramp-remote-shell-args ("-i" "-c")))))


(use-package terminal-colors
  :vc (:url "https://github.com/jamescherti/terminal-colors.el"
	    :rev :newest)
  :config
  (setq terminal-colors-default-theme "gnome-terminal-tango-light")
  (with-eval-after-load 'vterm
  (terminal-color-vterm-mode 1))
  (with-eval-after-load 'eat
    (terminal-colors-eat-mode 1))
  (with-eval-after-load 'term
    (terminal-colors-term-mode 1)))

;; (use-package forge
;; :ensure t
;; :after magit)

