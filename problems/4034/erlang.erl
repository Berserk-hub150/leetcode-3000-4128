-spec min_bishop_moves([integer()], [integer()]) -> integer().
min_bishop_moves([SR, SC], [TR, TC]) ->
    DR = SR - TR, DC = SC - TC,
    if
        (DR + DC) rem 2 =/= 0 -> -1;
        abs(DR) =:= abs(DC) -> 1;
        true -> 2
    end.
