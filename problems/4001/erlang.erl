-spec aggregate_time_series([[integer()]], [[integer()]]) -> [[integer()]].
aggregate_time_series(A, B) -> merge_series(A, B, []).

merge_series([], B, Acc) -> lists:reverse(Acc, B);
merge_series(A, [], Acc) -> lists:reverse(Acc, A);
merge_series([[T, X] | AT] = A, [[U, Y] | BT] = B, Acc) ->
    Next = [erlang:min(T, U), X + Y],
    if
        T =:= U -> merge_series(AT, BT, [Next | Acc]);
        T < U -> merge_series(AT, B, [Next | Acc]);
        true -> merge_series(A, BT, [Next | Acc])
    end.
