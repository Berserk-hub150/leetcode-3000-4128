-spec min_range(integer(), integer(), integer()) -> integer().
min_range(ArgA, ArgB, ArgC) ->
    S1 = #{},
    try
        S2 = maps:put(v_lo, erlang:min(ArgA, erlang:min(ArgB, ArgC)), S1),
        S3 = maps:put(v_hi, erlang:max(ArgA, erlang:max(ArgB, ArgC)), S2),
        S4 = maps:put(v_mid, ((((ArgA + ArgB) + ArgC) - maps:get(v_lo, S3)) - maps:get(v_hi, S3)), S3),
        throw({done, erlang:min((maps:get(v_hi, S4) - maps:get(v_lo, S4)), maps:get(v_mid, S4))})
    catch
        throw:{done, Result} -> Result
    end.

run_loop(Id, S, Cond, Body) ->
    try loop_step(S, Cond, Body)
    catch throw:{loop_break, Id, Final} -> Final end.
loop_step(S, Cond, Body) ->
    case Cond(S) of
        true -> loop_step(Body(S), Cond, Body);
        false -> S
    end.
new_array(N, V) ->
    A = atomics:new(erlang:max(1, N), [{signed, true}]),
    fill_array(A, 1, N, V), A.
fill_array(_, I, N, _) when I > N -> ok;
fill_array(A, I, N, V) -> atomics:put(A, I, V), fill_array(A, I+1, N, V).
