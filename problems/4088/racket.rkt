(define/contract (peak-valley-difference nums)
  (-> (listof exact-integer?) exact-integer?)
  (let loop ([xs nums] [ans 0])
    (match xs
      [(list* a b c rest)
       (loop (cdr xs) (+ ans (cond [(and (< a b) (> b c)) b]
                                   [(and (> a b) (< b c)) (- b)] [else 0])))]
      [_ ans])))
