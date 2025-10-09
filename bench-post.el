;;; -*- lexical-binding: t -*-

;;; Post-process benchmark output file

(require 'cl-lib)

(defun bp--read-current-buffer ()
  (save-excursion
    (goto-char (point-min))
    (named-let loop ((acc nil))
      (condition-case x
          (read (current-buffer))
        (end-of-file (nreverse acc))
        (:success (loop (cons x acc)))))))

(defun bp-parse (raw-data)
  "Parse raw data.  Return ((REV TEXTSIZE DATA) ...)
where DATA = ((BENCHMARK TIMES...) ...)"
  (mapcar (lambda (x)
            (let ((rev) (textsize)
                  (times (make-hash-table :test 'equal)))
              (dolist (item x)
                (pcase-exhaustive item
                  (`(revision ,(and r (pred stringp))) (setq rev r))
                  (`(textsize ,(and s (pred integerp))) (setq textsize s))
                  (`(,(and bench (pred stringp))
                     ,_time ,_gctime ,_gcs ,(and net-time (pred numberp)))
                   (when (plusp net-time)
                     (puthash bench
                              (cons net-time (gethash bench times))
                              times)))))
              (let ((bench-times
                     (mapcar (lambda (k)
                               (cons k (reverse (gethash k times))))
                             (sort (hash-table-keys times)))))
                (list rev textsize bench-times))))
          raw-data))

(defun bp-time-spread (bench-times)
  "Difference between minimum and median, relative to minimum."
  (mapcar (lambda (b)
            (let* ((key (car b))
                   (data (cdr b))
                   (n (length data))
                   (sorted (sort data))
                   (median (nth (/ n 2) sorted))
                   (low (nth 0 sorted))
                   (rel-spread (/ (- median low) low)))
              (cons key rel-spread)))
          bench-times))

(defun bp-aggregate (results fun)
  "Aggregate results applying FUN on each list of samples."
  (mapcar (lambda (rev-data)
            (let* ((rev (nth 0 rev-data))
                   (textsize (nth 1 rev-data))
                   (bench-times (nth 2 rev-data))
                   (min-times
                    (mapcar (lambda (b) (cons (car b) (funcall fun (cdr b))))
                            bench-times)))
              (cons rev (append min-times (list (cons "textsize" textsize))))))
          results))

(defun bp-relative (abs-results)
  (let* ((ref-data (car abs-results))
         (ref-times (cdr ref-data)))
    (mapcar (lambda (rev-data)
              (let* ((rev (car rev-data))
                     (bench-times (cdr rev-data))
                     (rel-times
                      (mapcar (lambda (b)
                                (let* ((key (car b))
                                       (val (cdr b))
                                       (ref (cdr (assoc key ref-times))))
                                  (cons key (/ val (float ref)))))
                              bench-times)))
                (cons rev rel-times)))
            abs-results)))
              
(defun bp-print-tsv (results multiplier)
  (let* ((names (mapcar #'car (cdr (car results)))))
    (princ (concat
            (mapconcat (lambda (x) (format "%.7s" x))
                       (cons "npatch" names)
                       "\t")
            "\n"))
    (let ((n 0))
      (dolist (r results)
        (let ((data (cdr r)))
          (princ (format "%d\t%s\n"
                         n
                         (mapconcat
                          (lambda (name)
                            (let ((x (* (cdr (assoc name data)) multiplier)))
                              (if (floatp x)
                                  (format "%.3f" x)
                                (format "%d" x))))
                                    names "\t")))
          (setq n (1+ n)))))))

(defun bp-file-to-tsv (file)
  (let* ((raw (with-temp-buffer
               (insert-file-contents file)
               (bp--read-current-buffer)))
         (res (bp-parse raw))
         (m (bp-aggregate res (lambda (data) (apply #'min data))))
         (rel (bp-relative m))
         (spread (mapcar (lambda (r)
                           (cons (nth 0 r) (bp-time-spread (nth 2 r))))
                         res)))
    (princ "relative times (min-aggregated):\n")
    (bp-print-tsv rel 1.0)
    (princ "\nspread from median (per cent):\n")
    (bp-print-tsv spread 100.0)))

(defun bp-to-tsv ()
  (dolist (file command-line-args-left)
    (princ (format "File %s\n" file))
    (bp-file-to-tsv file)
    (terpri)))
