;;; init.el --- Experiment: IntelliJ-like file tree with treemacs  -*- lexical-binding: t; -*-

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

(unless (package-installed-p 'treemacs)
  (package-refresh-contents)
  (package-install 'treemacs))

(require 'treemacs)
(treemacs-follow-mode t)
(treemacs-filewatch-mode t)
;; The `deferred' and `extended' modes need python3, which is not on PATH.
(treemacs-git-mode 'simple)

(global-set-key (kbd "M-0") #'treemacs)
