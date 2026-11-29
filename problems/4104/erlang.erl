-spec count_valid_substrings(unicode:unicode_binary()) -> integer().
count_valid_substrings(ArgS) ->
    S1 = #{},
    try
        S2 = maps:put(v_a, (-1), S1),
        S3 = maps:put(v_b, (-1), S2),
        S4 = maps:put(v_c, (-1), S3),
        S5 = maps:put(v_ans, 0, S4),
        S6 = maps:put(v_i, 0, S5),
        S7 = run_loop(1, S6, fun(S8) -> (maps:get(v_i, S8) < byte_size(ArgS)) end, fun(S8) ->
            S9 = maps:put(v_x, binary:at(ArgS, maps:get(v_i, S8)), S8),
            S10 = case (maps:get(v_x, S9) =:= 97) of
                true ->
                    S11 = maps:put(v_a, maps:get(v_i, S9), S9),
                    S11;
                false ->
                    S12 = case (maps:get(v_x, S9) =:= 98) of
                        true ->
                            S13 = maps:put(v_b, maps:get(v_a, S9), S9),
                            S13;
                        false ->
                            S14 = case (maps:get(v_x, S9) =:= 99) of
                                true ->
                                    S15 = maps:put(v_c, maps:get(v_b, S9), S9),
                                    S15;
                                false ->
                                    S9
                            end,
                            S14
                    end,
                    S12
            end,
            S16 = maps:put(v_ans, ((maps:get(v_ans, S10) + maps:get(v_i, S10)) - maps:get(v_c, S10)), S10),
            S17 = maps:put(v_i, (maps:get(v_i, S16) + 1), S16),
            S17
        end),
        throw({done, maps:get(v_ans, S7)})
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
