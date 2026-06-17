;; --- Treemacs core ---
(use-package treemacs
  :ensure t
  :defer t
  :init
  ;; Common keybinding to toggle Treemacs
  (global-set-key (kbd "M-0") #'treemacs-select-window)
  (global-set-key (kbd "C-x t 1") #'treemacs-delete-other-windows)
  (global-set-key (kbd "C-c o p") #'treemacs)
  (global-set-key (kbd "C-c t p") #'my/treemacs-current-dir)
  (global-set-key (kbd "C-x t d") #'treemacs-select-directory)
  (global-set-key (kbd "C-x t B") #'treemacs-bookmark)
  (global-set-key (kbd "C-x t C-t") #'treemacs-find-file)
  (global-set-key (kbd "C-x t M-t") #'treemacs-find-tag))

;; --- Projectile integration (projects) ---
(use-package treemacs-projectile
  :after (treemacs projectile)
  :ensure t)

;; --- Magit integration (git status) ---
(use-package treemacs-magit
  :after (treemacs magit)
  :ensure t)

;; --- Icons (like in Doom) ---
(use-package treemacs-all-the-icons
  :after treemacs
  :ensure t
  :config
  (treemacs-load-theme "all-the-icons"))

;; --- (Optional) LSP integration ---
;; If you want lsp-treemacs later
;; (use-package lsp-treemacs
;;   :after (lsp-mode treemacs)
;;   :ensure t)
;; Open Treemacs in the current project root (like Doom's default)
(defun my/treemacs-project-toggle ()
  "Open Treemacs at the project root, or toggle it if visible."
  (interactive)
  (if (project-current)
      (treemacs-display-current-project-exclusively)
    (treemacs)))

;; Open Treemacs in the current directory (like Doom's SPC o d)
(defun my/treemacs-current-dir ()
  "Open Treemacs at the current directory."
  (interactive)
  (treemacs-add-and-display-current-project))
