;;; -*- lexical-binding: t -*-

;;; rx-to-string of fairly large regexp
;;; Exercises: list tree traversals, consing, string concatenation

(defun rxtostr-setup () nil)

(defun rxtostr-run (_)
  (dotimes (_ 500)
    ;; from compile.el ('gnu' pattern, made more rx-like)
    (ignore
     (rx-to-string
     '(seq
       bol
       (opt (or (seq alpha
                     (one-or-more
                      (any "." "-" alnum))
                     ":"
                     (opt " "))
                (seq (one-or-more
                      (any "\t "))
                     (or "in " "from"))))
       (group-n 1
                (zero-or-more
                 (any "0-9"))
                (not (any "0-9" "\n"))
                (*? (or (not (any "\n :"))
                        (seq " "
                             (not (any "\n/" "-")))
                        (seq ":"
                             (not (any "\n "))))))
       ":"
       (opt " ")
       (group-n 2
                (one-or-more
                 (any "0-9")))
       (opt (or (seq "-"
                     (group-n 4
                              (one-or-more
                               (any "0-9")))
                     (opt "."
                          (group-n 5
                                   (one-or-more
                                    (any "0-9")))))
                (seq (any ".:")
                     (group-n 3
                              (one-or-more
                               (any "0-9")))
                     (opt "-"
                          (opt (group-n 4
                                        (one-or-more
                                         (any "0-9")))
                               ".")
                          (group-n 5
                                   (one-or-more
                                    (any "0-9")))))))
       ":"
       (or (seq (zero-or-more " ")
                (group-n 6
                         (or "FutureWarning"
                             "RuntimeWarning"
                             "Warning"
                             "warning"
                             "W:")))
           (seq (zero-or-more " ")
                (group-n 7
                         (or (seq (any "Ii")
                                  "nfo"
                                  (or eow
                                      (seq "rmation"
                                           (opt "al"))))
                             "I:"
                             (seq "[ skipping "
                                  (one-or-more ".")
                                  " ]")
                             "instantiated from" "required from"
                             (seq (any "Nn")
                                  "ote"))))
           (seq (zero-or-more " ")
                (any "Ee")
                "rror")
           (seq (opt (any "0-9"))
                (or (not (any "0-9" "\n"))
                    eol))
           (seq (any "0-9")
                (any "0-9")
                (any "0-9"))))
     ))
    ;; from cperl-mode.el (translated to rx)
    (ignore
     (rx-to-string
      '(or (group "(?\\#")
           (group "\\#")
           (group "[")
           (group "]")
           (group
            (or "(\\?\\?{" "()\\?{"))
           (group
            (or (seq (any "$@")
                     (group
                      (or (seq (any "A-Za-z" ":_")
                               (zero-or-more
                                (any "0-9A-Za-z" ":_")))
                          (seq "{"
                               (zero-or-more
                                (not (any "{}")))
                               "}")
                          (not (any "\t\n\f\r (){|"))))
                     (zero-or-more
                      (group
                       (or (seq (opt (group "->"))
                                "["
                                (zero-or-more
                                 (not (any "[]")))
                                "]")
                           (seq "{"
                                (zero-or-more
                                 (not (any "{}")))
                                "}")))))
                (any "$)*+.?^|")
                (seq "{"
                     (one-or-more
                      (any "0-9"))
                     "}")
                (seq "{"
                     (one-or-more
                      (any "0-9"))
                     ","
                     (zero-or-more
                      (any "0-9"))
                     "}")
                (seq "\\"
                     (any "ABEGLQUZbluz"))
                (seq "("
                     (opt (group
                           (or (seq "?"
                                    (group "(?"))
                               (seq "?"
                                    (any "!:=>?{"))
                               (seq "?"
                                    (one-or-more
                                     (any "imsx-"))
                                    (any "):"))
                               (seq "?("
                                    (one-or-more
                                     (any "0-9"))
                                    ")")
                               (seq "?<"
                                    (any "!="))))))))
           (seq "\\"
                (group nonl)))
      ))
    )
  nil)

(defun rxtostr-check (_) t)
