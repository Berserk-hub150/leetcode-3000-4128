(define/contract (count-valid-substrings sInput)
    (-> string? exact-integer?)
    (define s (list->vector (map char->integer (string->list sInput))))
    (define a 0)
    (define b 0)
    (define c 0)
    (define ans 0)
    (define i 0)
    (define x 0)
    (let/ec ret
        (set! a (- 1))
        (set! b (- 1))
        (set! c (- 1))
        (set! ans 0)
        (set! i 0)
        (let/ec break1
            (let loop1 ()
                (when (< i (vector-length s))
                    (set! x (vector-ref s i))
                    (if (= x 97)
                        (begin
                            (set! a i)
                        )
                        (begin
                            (if (= x 98)
                                (begin
                                    (set! b a)
                                )
                                (begin
                                    (if (= x 99)
                                        (begin
                                            (set! c b)
                                        )
                                        (begin
                                            (void)
                                        ))
                                ))
                        ))
                    (set! ans (- (+ ans i) c))
                    (set! i (+ i 1))
                    (loop1))))
        (ret ans)
    ))
