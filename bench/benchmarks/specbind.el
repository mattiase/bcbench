;;; -*- lexical-binding: t -*-

;;; Exercises: binding/unbinding a dynamic variable

(defvar specbind-x)

(defun specbind-run (n)
  (let ((s 0))
    (dotimes (_ n)
      (let ((specbind-x 1))
        (setq s (1+ s)))
      (let ((specbind-x 1))
        (setq s (1+ s)))
      (let ((specbind-x 1))
        (setq s (1+ s)))
      (let ((specbind-x 1))
        (setq s (1+ s)))
      (let ((specbind-x 1))
        (setq s (1+ s)))
      (let ((specbind-x 1))
        (setq s (1+ s)))
      (let ((specbind-x 1))
        (setq s (1+ s)))
      (let ((specbind-x 1))
        (setq s (1+ s)))
      (let ((specbind-x 1))
        (setq s (1+ s)))
      (let ((specbind-x 1))
        (setq s (1+ s)))
      )
    s))

(defconst specbind-iters 2000000)

(defun specbind-setup ()
  specbind-iters)

(defun specbind-check (res)
  (equal res (* specbind-iters 10)))
