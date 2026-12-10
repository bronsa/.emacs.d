;;; bronsacommander.el  -*- lexical-binding: t; -*-
;; bronsacommander: emacs client for the local bcd daemon.
;; Loaded only if the checkout exists, so this config still works on machines without it.

(defvar bronsacommander-dir (expand-file-name "~/src/bronsacommander")
  "Where the bronsacommander repo is checked out.")

(let ((lisp-dir (expand-file-name "emacs" bronsacommander-dir)))
  (when (file-directory-p lisp-dir)
    (add-to-list 'load-path lisp-dir)
    ;; bc opens links in Firefox on Windows, not in eww
    (setq bc-browser-command '("/mnt/c/Program Files/Mozilla Firefox/firefox.exe"))
    (require 'bc)
    ;; bc-mode binds C-c b (the *bc* status buffer: everything else is a
    ;; transient from there) and C-c B (from a file: findings, its session)
    (bc-mode 1)))
