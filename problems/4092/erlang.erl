-spec calculate_score(integer(), integer()) -> integer().
calculate_score(A,B) ->
    X = score_bits(A, 0), Y = score_bits(B, 0),
    if X >= Y -> X*Y; true -> Y div X end.
score_bits(0,C) -> C;
score_bits(N,C) -> score_bits(N band (N-1), C+1).
