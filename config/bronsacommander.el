;;; bronsacommander.el  -*- lexical-binding: t; -*-
;; bronsacommander: emacs client for the local bcd daemon.
;; Loaded only if the checkout exists, so this config still works on machines without it.

(defvar bronsacommander-dir (expand-file-name "~/bronsacommander")
  "Where the bronsacommander repo is checked out.")

(let ((lisp-dir (expand-file-name "emacs" bronsacommander-dir)))
  (when (file-directory-p lisp-dir)
    (add-to-list 'load-path lisp-dir)
    (require 'bc)
    (bc-mode 1)
    (global-set-key (kbd "C-c b e") #'bc-events)
    (global-set-key (kbd "C-c b s") #'bc-say)
    (global-set-key (kbd "C-c b S") #'bc-start)))
