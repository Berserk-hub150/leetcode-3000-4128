(define/contract (largest-integer n s)
  (-> exact-integer? exact-integer? exact-integer?)
  (if (> s (* 9 n))
      -1
      (let loop ([i n] [remaining s] [result 0])
        (if (zero? i)
            result
            (let ([digit (min 9 remaining)])
              (loop (sub1 i) (- remaining digit) (+ (* 10 result) digit)))))))
