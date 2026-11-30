;; Kotlin: kotlin-ts-mode (tree-sitter)

(require 'treesit)

;; Grammar source. Install once per machine with
;; M-x treesit-install-language-grammar RET kotlin RET
(add-to-list 'treesit-language-source-alist
             '(kotlin "https://github.com/fwcd/tree-sitter-kotlin"))

;; kotlin-ts-mode registers no auto-mode-alist entry itself. The mode is autoloaded, so
;; naming it here is enough - no `require' needed. .kts covers Gradle build scripts.
(add-to-list 'auto-mode-alist '("\\.kts?\\'" . kotlin-ts-mode))

(defun my-kotlin-ts-mode-setup ()
  ;; kotlin-ts-mode sets no defun type, so `treesit-major-mode-setup' leaves
  ;; beginning/end-of-defun on their regexp fallback, which finds nothing in Kotlin.
  ;; This is what that setup would have done; M-<up>/M-<down> rely on it.
  (setq-local treesit-defun-type-regexp
              (rx bos (or "class" "object" "function") "_declaration" eos))
  (setq-local beginning-of-defun-function #'treesit-beginning-of-defun)
  (setq-local end-of-defun-function #'treesit-end-of-defun))

(add-hook 'kotlin-ts-mode-hook 'my-kotlin-ts-mode-setup)
