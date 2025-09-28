;;; -*- lexical-binding: t -*-

;;; Slow-converging π approximation
;;; Exercises: floating-point arithmetic, GC, looping.

(defun pi-approx (iters)
  (let ((p 0)
        (n 1)
        (n-max (* iters 4)))
    (while (< n n-max)
      (setq p (+ p (- (/ 4.0 n) (/ 4.0 (+ n 2)))))
      (setq n (+ n 4)))
    p))

(defun pi-setup () nil)

(defun pi-run (_)
  (pi-approx 2000000))

(defun pi-check (res)
  (< (abs (- res float-pi)) 1e-6))
