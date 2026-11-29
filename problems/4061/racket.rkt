(define/contract (min-queen-moves source target)
  (-> (listof exact-integer?) (listof exact-integer?) exact-integer?)
  (define dr (- (first source) (first target)))
  (define dc (- (second source) (second target)))
  (cond [(and (zero? dr) (zero? dc)) 0]
        [(or (zero? dr) (zero? dc) (= (abs dr) (abs dc))) 1]
        [else 2]))
