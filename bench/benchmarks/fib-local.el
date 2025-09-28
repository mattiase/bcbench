;;; -*- lexical-binding: t -*-

;;; Naive recursive Fibonacci number computation.
;;; Exercises: (recursive) calls to local function, integer arithmetic.

(defun fib-local-setup () nil)

(defun fib-local-run (_)
  (letrec ((fib (lambda (n)
                  (if (<= n 1)
                      n
                    (+ (funcall fib (- n 1)) (funcall fib (- n 2)))))))
    (funcall fib 35)))

(defun fib-local-check (res) (equal res 9227465))
