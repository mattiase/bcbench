;;; -*- lexical-binding: t -*-

;;; String distance computation.
;;; Exercises: vector aref/aset, looping, integer arithmetic,
;;; comparisons and min/max.

(eval-when-compile
  (require 'cl-lib))

;; Optimal string alignment distance, also known as the restricted
;; Damerau-Levenshtein distance: a simplified version of
;; Damerau-Levenshtein that does not permit multiple edits to the same
;; character, so AB -> BA -> BCA is not allowed. It is not a true
;; metric (triangle equality does not hold) but much simpler to
;; implement than Damerau-Levenshtein, close enough in practice, and
;; faster.
(defun osa-dist (s1 s2)
  ;; `aref' on vectors is currently faster than on strings, so this is
  ;; probably a gain for large strings.
  (setq s1 (string-to-vector s1))
  (setq s2 (string-to-vector s2))
  (let* ((len1 (length s1))
         (len2 (length s2))
         (u (make-vector (+ len2 1) 0))
         (v (make-vector (+ len2 1) 0)))
    (dotimes (j (+ len2 1))
      (aset u j j))
    (let ((i 1))
      (while (<= i len1)
        (let ((a 0)
              (b (- i 2)))
          (aset v 0 i)
          (let ((j 1))
            (while (<= j len2)
              (let* ((subst
                      (if (= (aref s1 (- i 1))
                             (aref s2 (- j 1)))
                          0 1))
                     (d-subst (+ (aref u (- j 1)) subst))
                     (d-ins (+ (aref v (- j 1)) 1))
                     (d-del (+ (aref u j) 1))
                     (d-ids (min d-ins d-del d-subst))
                     (dij
                      (if (and (> i 1) (> j 1)
                               (= (aref s1 (- i 1))
                                  (aref s2 (- j 2)))
                               (= (aref s1 (- i 2))
                                  (aref s2 (- j 1))))
                          (min d-ids (+ a subst))
                        d-ids)))
                (setq a b)
                (setq b (aref v j))
                (aset v j dij))
              (setq j (1+ j))))
          (cl-rotatef u v))
        (setq i (1+ i))))
    (aref u len2)))

(defun leven-setup ()
  (let ((chars (mapcar (lambda (c) (+ ?A (% c 26)))
                       (number-sequence 1 1200))))
    (list (apply #'string chars)
          (apply #'string (reverse chars)))))

(defun leven-run (ss)
  (let ((s1 (nth 0 ss))
        (s2 (nth 1 ss)))
    (list
     (osa-dist s1 s1)
     (osa-dist s1 s2)
     (osa-dist s2 s1)
     (osa-dist s2 s2))))

(defun leven-check (res)
  (equal res '(0 1107 1107 0)))
