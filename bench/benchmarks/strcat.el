;;; -*- lexical-binding: t -*-

;;; Build large string from increasingly larger parts
;;; Exercises: string concatenation, GC, (recursive) function calls

(defun strcat (n b)
  (if (= n 1)
      (number-to-string b)
    (let ((m (/ n 2)))
      (concat (strcat m b) "," (strcat (- n m) (+ b m))))))

(defun strcat-setup () nil)

(defun strcat-run (_)
  (strcat 500000 0))

(defun strcat-check (res)
  (equal (length res) 3388889))
