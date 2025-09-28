;;; -*- lexical-binding: t -*-

;;; Call subr from Lisp
;;; Exercising: subr funcall

(defun subr-setup () #'identity)

(defun subr-run (arg)
  (let ((n 4000000))
    (while (> n 0)
      ;; Unrolled by 10, nested.
      (funcall arg (funcall arg (funcall arg (funcall arg (funcall arg (funcall arg (funcall arg (funcall arg (funcall arg (funcall arg nil))))))))))
      (setq n (1- n)))))

(defun subr-check (_) t)
