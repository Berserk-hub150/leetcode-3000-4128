-spec count_special_integers([integer()]) -> integer().
count_special_integers(Nums) ->
    Counts = block_counts(Nums, none, #{}),
    length([C || C <- maps:values(Counts), C =:= 1]).
block_counts([], _, Counts) -> Counts;
block_counts([X|Rest], X, Counts) -> block_counts(Rest, X, Counts);
block_counts([X|Rest], _, Counts) ->
    block_counts(Rest, X, maps:update_with(X, fun(C) -> C+1 end, 1, Counts)).
