-spec max_difference([integer()]) -> integer().
max_difference(ArgNumsInput) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = maps:put(v_next1, 0, S2),
        S4 = maps:put(v_next2, 0, S3),
        S5 = maps:put(v_i, (maps:get(v_n, S4) - 1), S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_i, S7) >= 0) end, fun(S7) ->
            S8 = maps:put(v_x, element((maps:get(v_i, S7))+1, ArgNums), S7),
            S9 = maps:put(v_v, (maps:get(v_x, S8) + maps:get(v_next1, S8)), S8),
            S10 = case ((maps:get(v_x, S9) rem 3) =:= 0) of
                true ->
                    S11 = maps:put(v_v, (maps:get(v_x, S9) - maps:get(v_next1, S9)), S9),
                    S11;
                false ->
                    S9
            end,
            S12 = case ((maps:get(v_i, S10) + 1) < maps:get(v_n, S10)) of
                true ->
                    S13 = maps:put(v_s, (maps:get(v_x, S10) + element(((maps:get(v_i, S10) + 1))+1, ArgNums)), S10),
                    S14 = maps:put(v_t, (maps:get(v_s, S13) + maps:get(v_next2, S13)), S13),
                    S15 = case ((maps:get(v_s, S14) rem 3) =:= 0) of
                        true ->
                            S16 = maps:put(v_t, (maps:get(v_s, S14) - maps:get(v_next2, S14)), S14),
                            S16;
                        false ->
                            S14
                    end,
                    S17 = maps:put(v_v, erlang:max(maps:get(v_v, S15), maps:get(v_t, S15)), S15),
                    S17;
                false ->
                    S10
            end,
            S18 = maps:put(v_next2, maps:get(v_next1, S12), S12),
            S19 = maps:put(v_next1, maps:get(v_v, S18), S18),
            S20 = maps:put(v_i, (maps:get(v_i, S19) - 1), S19),
            S20
        end),
        throw({done, maps:get(v_next1, S6)})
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
