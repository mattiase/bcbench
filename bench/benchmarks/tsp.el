;;; -*- lexical-binding: t -*-

;;; Brute-force travelling salesman problem
;;; Exercises: vector read/write, looping, integer arithmetic, function calls

(defun tsp-next-perm (v n)
  (let ((i 0))
    ;; Find length of reverse-ordered prefix
    (while (and (< (1+ i) n)
                (> (aref v i) (aref v (1+ i))))
      (setq i (1+ i)))
    ;; 0..i are reversed.
    (if (>= i (- n 1))
        nil
      ;; Find first element in that prefix that is less than a[i+1].
      (let ((j 0)
            (k (1+ i)))
        (while (and (<= j i)
                    (> (aref v j) (aref v k)))
          (setq j (1+ j)))
        (aset v j (prog1 (aref v k) (aset v k (aref v j)))))
      ;; reverse 0..i
      (let ((j 0)
            (k i))
        (while (< j k)
          (aset v j (prog1 (aref v k) (aset v k (aref v j))))
          (setq j (1+ j))
          (setq k (1- k))))
      t)))

(defun tsp-cycle-dist (distances path)
  (let* ((n (length path))
         (d 0)
         (i 0)
         (prev (- n 1)))
    (while (< i n)
      (setq d (+ d (aref (aref distances prev) i)))
      (setq prev i)
      (setq i (1+ i)))
    d))

(defun tsp-tsp (distances n)
  (let ((v (make-vector n nil))
        (i 0))
    (while (< i n)
      (aset v i i)
      (setq i (1+ i)))
    (let ((mindist most-positive-fixnum))
      (while
          (progn
            (setq mindist (min mindist (tsp-cycle-dist distances v)))
            (tsp-next-perm v n)))
      mindist)))

(defun tsp-make-seed ()
  (list 239483341))

(defun tsp-random (seed n)
  ;; Not good nor fast but deterministic.
  (% (setcar seed (% (+ (* (car seed) 1664525) 1013904223) (ash 1 32))) n))

(defun tsp-gen-distances (seed n)
  (let ((dists (make-vector n nil)))
    (let ((i 0))
      (while (< i n)
        (aset dists i (make-vector n nil))
        (setq i (1+ i))))
    (let ((i 0))
      (while (< i n)
        (let ((j 0))
          (while (<= j i)
            (let ((d (tsp-random seed 1000)))
              (aset (aref dists i) j d)
              (aset (aref dists j) i d))
            (setq j (1+ j))))
        (setq i (1+ i))))
    dists))

(defun tsp-setup ()
  (tsp-gen-distances (tsp-make-seed) 10))

(defun tsp-run (distances)
  (tsp-tsp distances 10))

(defun tsp-check (res)
  (equal res 3210))
