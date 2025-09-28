;;; -*- lexical-binding: t -*-

;;; Exercising: mapc on vector, call subr from C

(defun mapc-setup ()
  (make-vector 1000 nil))

(defun mapc-run (v)
  (let ((n 2000))
    (while (> n 0)
      ;; Unrolled by 10, nested.
      (mapc 'identity (mapc 'identity (mapc 'identity (mapc 'identity (mapc 'identity (mapc 'identity (mapc 'identity (mapc 'identity (mapc 'identity (mapc 'identity v))))))))))
      (setq n (1- n)))))

(defun mapc-check (_) t)

