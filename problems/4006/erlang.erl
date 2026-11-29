-spec count_valid_prefixes(unicode:unicode_binary()) -> integer().
count_valid_prefixes(S) -> count_prefixes(S, 0, 0).
count_prefixes(<<>>, _, Ans) -> Ans;
count_prefixes(<<C, Rest/binary>>, B, Ans) ->
    Next = B + case C of $1 -> 1; _ -> -1 end,
    Inc = case abs(Next) =< 1 of true -> 1; false -> 0 end,
    count_prefixes(Rest, Next, Ans + Inc).
