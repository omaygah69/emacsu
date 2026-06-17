;; Binding Vows
(global-set-key (kbd "C->") 'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c m a") 'mc/mark-all-like-this)
(global-set-key (kbd "C-=") #'er/expand-region)
(global-set-key (kbd "C-c o t")
                (lambda ()
                  (interactive)
                  (split-window-below)  
                  (other-window 1)      
                  (vterm)))
(global-set-key (kbd "C-c o T" ) 'vterm)
(global-set-key (kbd "C-c c c") 'compile)
(global-set-key (kbd "C-c c C") 'recompile)
(global-set-key (kbd "C-c c d") 'lsp-find-definition)
;; (global-set-key (kbd "C-c o p" ) 'treemacs)

(global-set-key (kbd "(") 
                (lambda () 
                  (interactive) 
                  (if (use-region-p) 
                      (surround-insert "(") 
                    (self-insert-command 1))))

(global-set-key (kbd "{") 
                (lambda () 
                  (interactive) 
                  (if (use-region-p) 
                      (surround-insert "{") 
                    (self-insert-command 1))))

(global-set-key (kbd "[") 
                (lambda () 
                  (interactive) 
                  (if (use-region-p) 
                      (surround-insert "[") 
                    (self-insert-command 1))))

(global-set-key (kbd "\"") 
                (lambda () 
                  (interactive) 
                  (if (use-region-p) 
                      (surround-insert "\"") 
                    (self-insert-command 1))))

(defun rc/duplicate-line ()
  "Duplicate the line."
  (interactive)
  (let* ((column (- (point) (line-beginning-position))) ; Save cursor's column position
         (line (buffer-substring (line-beginning-position) (line-end-position)))) ; Get the current line
    (save-excursion
      (move-end-of-line 1)
      (newline)
      (insert line)) ; Duplicate the line below
    (forward-line 1) ; Move cursor to the duplicated line
    (move-to-column column))) ; Restore the cursor's column position



(defun open-config ()
  "Open the init file."
  (interactive)
  (find-file user-init-file))

(defun mark-current-line ()
  "Mark the entire current line."
  (interactive)
  (beginning-of-line)
  (set-mark (line-end-position)))

(defun rc/treemacs-toggle-current-project ()
  "Toggle Treemacs, showing only the current project."
  (interactive)
  (if (treemacs-current-visibility)
      (treemacs)
    (progn
      (treemacs)
      (treemacs-add-and-display-current-project))))

(global-set-key (kbd "C-c l") 'mark-current-line)
(global-set-key (kbd "C-c e") 'open-config)
(global-set-key (kbd "C-,") 'rc/duplicate-line)
(global-set-key (kbd "C-c o p" ) 'rc/treemacs-toggle-current-project)

(global-set-key (kbd "C-M-h") 'windmove-left)
(global-set-key (kbd "C-M-l") 'windmove-right)
(global-set-key (kbd "C-M-k") 'windmove-up)
(global-set-key (kbd "C-M-j") 'windmove-down)
