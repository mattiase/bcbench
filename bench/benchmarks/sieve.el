;;; -*- lexical-binding: t -*-

;;; Sieve of Eratosthenes
;;; Exercises: vector read/write, looping

(defun sieve (n)
  (let ((a (make-vector n nil))
        (p 0)
        (i 2))
    (while (< i n)
      (unless (aref a i)
        (setq p (1+ p))
        (let ((j i))
          (while (< j n)
            (aset a j t)
            (setq j (+ j i)))))
      (setq i (1+ i)))
    p))

(defun sieve-setup () nil)

(defun sieve-run (_)
  (sieve 5000000))

(defun sieve-check (res) (equal res 348513))
