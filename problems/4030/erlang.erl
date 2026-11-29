-spec is_palindromic(unicode:unicode_binary()) -> boolean().
is_palindromic(S) ->
    Bytes = binary_to_list(S),
    lists:all(fun({A,B}) -> A =:= reverse_byte(B, 8, 0) end,
              lists:zip(Bytes, lists:reverse(Bytes))).
reverse_byte(_, 0, Acc) -> Acc;
reverse_byte(B, N, Acc) -> reverse_byte(B bsr 1, N-1, (Acc bsl 1) bor (B band 1)).
