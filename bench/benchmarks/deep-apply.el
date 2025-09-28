;;; -*- lexical-binding: t -*-

;;; Exercising: apply, indirect funcalls, deep recursion

(defun deep-apply-setup () nil)

(defun deep-apply-1 (f n)
  (when (> n 0)
    (apply f f (1- n) nil)))

(defun deep-apply-run (_)
  (let ((max-lisp-eval-depth 10000)
        (iters 20000)
        (depth 1000))
    (dotimes (_ iters)
      (deep-apply-1 #'deep-apply-1 depth))))

(defun deep-apply-check (_) t)
