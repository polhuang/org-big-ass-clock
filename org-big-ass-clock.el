;;; org-big-ass-clock.el --- Big ASCII clock for org-clock -*- lexical-binding: t; -*-

;; Author:
;; Version: 0.1
;; Package-Requires: ((emacs "27.1"))
;; Keywords: org, clock, pomodoro

;;; Commentary:

;; Displays org-clock elapsed time (or org-pomodoro countdown) as large
;; ASCII-art digits in a dedicated frame.  Activate with
;; M-x org-big-ass-clock-mode.

;;; Code:

(require 'org-clock)

(defgroup org-big-ass-clock nil
  "Big ASCII clock display for org-clock."
  :group 'org-clock
  :prefix "org-big-ass-clock-")

(defcustom org-big-ass-clock-warning-threshold 300
  "Seconds remaining before warning face activates during pomodoro."
  :type 'integer
  :group 'org-big-ass-clock)

(defcustom org-big-ass-clock-frame-parameters nil
  "Additional frame parameters for the clock frame.
These are merged with the defaults, so you can override position,
font, etc."
  :type '(alist :key-type symbol :value-type sexp)
  :group 'org-big-ass-clock)

(defface org-big-ass-clock-digit
  '((t :foreground "white"))
  "Face for clock digits."
  :group 'org-big-ass-clock)

(defface org-big-ass-clock-warning
  '((t :foreground "red"))
  "Face for clock digits when pomodoro time is running low."
  :group 'org-big-ass-clock)

(defface org-big-ass-clock-task
  '((t :inherit default))
  "Face for the task name below the clock."
  :group 'org-big-ass-clock)

(provide 'org-big-ass-clock)
;;; org-big-ass-clock.el ends here
