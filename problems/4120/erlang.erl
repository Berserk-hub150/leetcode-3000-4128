-spec count_dominant_elements([integer()]) -> integer().
count_dominant_elements([_]) -> 1;
count_dominant_elements([A,B|Rest]) ->
    dominant_middle([A,B|Rest], indicator(A >= B)).
indicator(true) -> 1;
indicator(false) -> 0.
dominant_middle([A,B], Ans) -> Ans + indicator(B >= A);
dominant_middle([A,B,C|Rest], Ans) ->
    dominant_middle([B,C|Rest], Ans + indicator(2*B >= A+C)).
