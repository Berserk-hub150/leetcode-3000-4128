(define/contract (min-bishop-moves source target)
  (-> (listof exact-integer?) (listof exact-integer?) exact-integer?)
  (define dr (- (first source) (first target)))
  (define dc (- (second source) (second target)))
  (cond [(odd? (+ dr dc)) -1]
        [(= (abs dr) (abs dc)) 1]
        [else 2]))
