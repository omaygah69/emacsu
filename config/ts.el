(functionp 'module-load) ; should be t
;; (require 'tree-sitter)
;; (require 'tree-sitter-langs)

;; (add-to-list 'major-mode-remap-alist '(c-mode . c-ts-mode))
;; (add-to-list 'major-mode-remap-alist '(c++-mode . c++-ts-mode))
;; (add-to-list 'major-mode-remap-alist '(csharp-mode . csharp-ts-mode))
;; ;; Enable tree-sitter-based highlighting
(add-hook 'c-ts-mode-hook #'tree-sitter-hl-mode)
(add-hook 'c++-ts-mode-hook #'tree-sitter-hl-mode)
(add-hook 'csharp-ts-mode-hook #'tree-sitter-hl-mode)

;; Optional: set indentation style/offset
(setq c-ts-mode-indent-offset 4)
(setq c-ts-mode-indent-style 'bsd)  ;; or your preferred style

(setq c++-ts-mode-indent-offset 4)
(setq c++-ts-mode-indent-style 'bsd)  ;; or your preferred style

(setq csharp-ts-mode-indent-offset 4)
(setq csharp-ts-mode-indent-style 'bsd)  ;; or your preferred style
