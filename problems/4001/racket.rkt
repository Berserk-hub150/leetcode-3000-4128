(define/contract (aggregate-time-series series1 series2)
  (-> (listof (listof exact-integer?))
      (listof (listof exact-integer?))
      (listof (listof exact-integer?)))
  (let loop ([a series1] [b series2] [acc '()])
    (cond
      [(null? a) (append (reverse acc) b)]
      [(null? b) (append (reverse acc) a)]
      [else
       (let* ([t (caar a)] [u (caar b)]
              [pair (list (min t u) (+ (cadar a) (cadar b)))])
         (loop (if (<= t u) (cdr a) a)
               (if (<= u t) (cdr b) b)
               (cons pair acc)))])))
