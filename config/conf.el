;; Modes Config
(defun my-c-mode ()
  "Set custom indent width for C and derived modes."
  (setq c-basic-offset 4)      ;; Set indentation width to 4
  (setq tab-width 4)           ;; Set tab width to 4
  (setq indent-tabs-mode nil)) ;; Use spaces instead of tabs

(defun my-go-mode ()
  "Custom indentation settings for Go."
  (setq tab-width 4)           ;; Display width of a tab
  (setq indent-tabs-mode t)    ;; Use real tabs (Go standard)
  (add-hook 'before-save-hook #'gofmt-before-save nil t)) ;; Run gofmt on save

(add-hook 'c-mode-hook 'my-c-mode)
(add-hook 'c++-mode-hook 'my-c-mode)
(add-hook 'go-mode-hook 'my-go-mode)


