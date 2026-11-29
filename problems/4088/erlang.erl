-spec peak_valley_difference([integer()]) -> integer().
peak_valley_difference(Nums) -> peak_diff(Nums, 0).
peak_diff([A,B,C|Rest], Ans) ->
    V = if A < B, B > C -> B; A > B, B < C -> -B; true -> 0 end,
    peak_diff([B,C|Rest], Ans+V);
peak_diff(_, Ans) -> Ans.
