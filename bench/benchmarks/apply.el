;;; -*- lexical-binding: t -*-

;;; Exercising: apply, indirect funcall

(defun apply-setup () nil)

(defun apply-run (a)
  (let ((n 1000000)
        (ign (lambda () nil)))
    (while (> n 0)
      ;; Unrolled by 10, nested.
      (apply ign (apply ign (apply ign (apply ign (apply ign (apply ign (apply ign (apply ign (apply ign (apply ign a))))))))))
      (setq n (1- n)))))

(defun apply-check (_) t)

  
