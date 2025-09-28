;;; -*- lexical-binding: t -*-

;;; Counter implemented as function closure
;;; Exercises: calling a function that modifies a captured free variable

(defun closure-run (n)
  (let ((counter (let ((x 0)) (lambda () (setq x (1+ x))))))
    (dotimes (_ n)
      (funcall counter)
      (funcall counter)
      (funcall counter)
      (funcall counter)
      (funcall counter)
      (funcall counter)
      (funcall counter)
      (funcall counter)
      (funcall counter)
      (funcall counter))
    (funcall counter)))

(defconst closure-iters 2000000)

(defun closure-setup ()
  closure-iters)

(defun closure-check (res)
  (equal res (+ (* closure-iters 10) 1)))
