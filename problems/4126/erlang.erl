-spec count_valid_strings(integer(), integer()) -> integer().
count_valid_strings(ArgN, ArgK) ->
    S1 = #{},
    try
        S2 = maps:put(v_mod, 1000000007, S1),
        S3 = maps:put(v_first, erlang:min(ArgN, ArgK), S2),
        S4 = maps:put(v_ans, 1, S3),
        S5 = maps:put(v_side, 0, S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_side, S7) < 2) end, fun(S7) ->
            S8 = maps:put(v_a, 26, S7),
            S9 = maps:put(v_exp, maps:get(v_first, S8), S8),
            S10 = case (maps:get(v_side, S9) =:= 1) of
                true ->
                    S11 = maps:put(v_a, 25, S9),
                    S12 = maps:put(v_exp, (ArgN - maps:get(v_first, S11)), S11),
                    S12;
                false ->
                    S9
            end,
            S13 = run_loop(2, S10, fun(S14) -> (maps:get(v_exp, S14) > 0) end, fun(S14) ->
                S15 = case ((maps:get(v_exp, S14) rem 2) =:= 1) of
                    true ->
                        S16 = maps:put(v_ans, ((maps:get(v_ans, S14) * maps:get(v_a, S14)) rem maps:get(v_mod, S14)), S14),
                        S16;
                    false ->
                        S14
                end,
                S17 = maps:put(v_a, ((maps:get(v_a, S15) * maps:get(v_a, S15)) rem maps:get(v_mod, S15)), S15),
                S18 = maps:put(v_exp, (maps:get(v_exp, S17) div 2), S17),
                S18
            end),
            S19 = maps:put(v_side, (maps:get(v_side, S13) + 1), S13),
            S19
        end),
        throw({done, maps:get(v_ans, S6)})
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
