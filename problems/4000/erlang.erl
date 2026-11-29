-spec largest_integer(integer(), integer()) -> integer().
largest_integer(N, S) when S > 9 * N -> -1;
largest_integer(N, S) -> build_largest(N, S, 0).

build_largest(0, _, Result) -> Result;
build_largest(N, S, Result) ->
    Digit = erlang:min(9, S),
    build_largest(N - 1, S - Digit, Result * 10 + Digit).
