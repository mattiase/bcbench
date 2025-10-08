;;; -*- lexical-binding: t -*-

;;; Small benchmark collection.
;;; To run, use `bench-run' in batch mode:
;;; emacs -Q -batch -l bench.elc -f bench-run [BENCHMARKS...]

(eval-when-compile
  (require 'cl-lib))

(defconst bench-directory
  (concat (let ((file (or load-file-name buffer-file-name)))
            (or (and file (file-name-directory file))
                default-directory))
          "benchmarks/"))

(defun bench-run-benchmarks (selection reps)
  "Run benchmarks from SELECTION, each REPS times, and report results.
If SELECTION is nil, all benchmarks are run.
Otherwise it is a list of names of benchmarks to run."
  (let* ((sources (directory-files bench-directory t (rx ".el" eos)))
         (available (mapcar #'file-name-sans-extension
                            (mapcar #'file-name-nondirectory sources)))
         (chosen nil))
    (when selection
      (dolist (s selection)
        (unless (member s available)
          (error "No benchmark named %S" s))))
    (dolist (source sources)
      (let* ((sans-suffix (file-name-sans-extension source))
             (name (file-name-nondirectory sans-suffix)))
        (when (or (not selection) (member name selection))
          ;;(byte-compile-file source)
          (load (concat sans-suffix ".elc") nil t)
          (push name chosen))))
    (let* ((names (sort chosen #'string-lessp))
           (results nil))
      (princ "# benchmark  |  elapsed |    in GC | GCs |   non-GC\n")
      (dotimes (i reps)
        (dolist (name names)
          (message "pass %d/%d" (1+ i) reps)
          (let* ((setup (intern (concat name "-setup")))
                 (runner (intern (concat name "-run")))
                 (checker (intern (concat name "-check")))
                 (arg (funcall setup)))
            (garbage-collect)
            (let* ((gcs0 gcs-done)
                   (gc-elapsed0 gc-elapsed)
                   (t0 (float-time))
                   (result (funcall runner arg))
                   (dt (- (float-time) t0))
                   (gcs (- gcs-done gcs0))
                   (gc-time (- gc-elapsed gc-elapsed0))
                   (non-gc-time (- dt gc-time)))
              (cl-assert (funcall checker result))
              (princ
               (format
                "| %-10s | %8.5f | %8.5f | %3d | %8.5f\n"
                name dt gc-time gcs non-gc-time))
              (push (list name dt gc-time gcs non-gc-time) results))))))))

(defun bench-run ()
  "Run benchmarks named on the command line, or all if none specified."
  (bench-run-benchmarks command-line-args-left 5))
