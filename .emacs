(setq compilation-environment '("LANG=C.UTF-8"))
(setq config-dir (expand-file-name "config" user-emacs-directory))
(setq custom-file "~/.emacs-custom.el")
;; Load the custom file if it exists
;; (load custom-file 'noerror)
(when (file-exists-p custom-file)
  (load custom-file))
;; (add-hook 'emacs-startup-hook
;;           (lambda ()
;;             (vterm)              
;;             (vterm-send-string "peaclock\n")  
;;             ))

(load (expand-file-name "conf.el" config-dir))
(load (expand-file-name "keybindings.el" config-dir))
(load (expand-file-name "packages.el" config-dir))
(load (expand-file-name "lsp.el" config-dir))
(load (expand-file-name "ts.el" config-dir))

;; Load custom themes

(add-to-list 'custom-theme-load-path "~/.emacs.d/themes/")
;; (load-theme ' everforest-hard-dark t)

;; Configs

;; (whitespace-mode -1)
(setq make-backup-files nil)
(menu-bar-mode 0)
(tool-bar-mode 0)
(scroll-bar-mode 0)
(pending-delete-mode)
(electric-pair-mode 1)
(yas-global-mode 1)
(setq inhibit-splash-screen t)
(setq display-line-numbers-type 'relative)  
(global-display-line-numbers-mode t)
(global-tree-sitter-mode)
(global-company-mode)
;; (add-to-list 'display-buffer-alist
;;              '("\\*compilation\\*"
;;                (display-buffer-below-selected)))
(setq display-buffer-alist
      '(("\\*compilation\\*"
	 (display-buffer-reuse-window
	  display-buffer-below-selected)
	 (window-height . 0.4))))
(require 'ansi-color)
(add-hook 'compilation-filter-hook 'ansi-color-apply)
(set-frame-parameter nil 'alpha-background 100)
(add-to-list 'default-frame-alist '(alpha-background . 100))
(windmove-mode)
(windmove-default-keybindings)

;; Fonts : "Comic mono", "Iosevka", "JetBrains Mono Nerd Font"
(set-face-attribute 'default nil :family "Iosevka" :height 130)
;; (add-to-list 'default-frame-alist '(font . "JetBrains Mono Nerd Font-20"))
(setq mc/always-run-for-all nil)

(require 'ansi-color)
(defun endless/colorize-compilation ()
  "Colorize from `compilation-filter-start' to `point'."
  (let ((inhibit-read-only t))
    (ansi-color-apply-on-region
     compilation-filter-start (point))))

(add-hook 'compilation-filter-hook
          #'endless/colorize-compilation)
