-spec min_queen_moves([integer()], [integer()]) -> integer().
min_queen_moves([SR, SC], [TR, TC]) ->
    DR = SR - TR, DC = SC - TC,
    if
        DR =:= 0, DC =:= 0 -> 0;
        DR =:= 0; DC =:= 0; abs(DR) =:= abs(DC) -> 1;
        true -> 2
    end.
