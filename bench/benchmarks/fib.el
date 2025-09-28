;;; -*- lexical-binding: t -*-

;;; Naive recursive Fibonacci number computation.
;;; Exercises: (recursive) function calls, integer arithmetic.

(defun fib (n)
  (if (<= n 1)
      n
    (+ (fib (- n 1)) (fib (- n 2)))))

(defun fib-setup () nil)

(defun fib-run (_)
  (fib 36))

(defun fib-check (res) (equal res 14930352))
