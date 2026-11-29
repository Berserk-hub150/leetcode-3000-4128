-spec count_consistent([integer()]) -> integer().
count_consistent(ArgNumsInput) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = maps:put(v_ans, 0, S2),
        S4 = maps:put(v_i, 0, S3),
        S5 = run_loop(1, S4, fun(S6) -> (maps:get(v_i, S6) < maps:get(v_n, S6)) end, fun(S6) ->
            S7 = maps:put(v_a, element((maps:get(v_i, S6))+1, ArgNums), S6),
            S8 = maps:put(v_b, maps:get(v_a, S7), S7),
            S9 = maps:put(v_j, maps:get(v_i, S8), S8),
            S10 = run_loop(2, S9, fun(S11) -> (maps:get(v_j, S11) < maps:get(v_n, S11)) end, fun(S11) ->
                S12 = maps:put(v_a, (maps:get(v_a, S11) band element((maps:get(v_j, S11))+1, ArgNums)), S11),
                S13 = maps:put(v_b, erlang:min(maps:get(v_b, S12), element((maps:get(v_j, S12))+1, ArgNums)), S12),
                S14 = case (maps:get(v_a, S13) =:= maps:get(v_b, S13)) of
                    true ->
                        S15 = maps:put(v_ans, (maps:get(v_ans, S13) + 1), S13),
                        S15;
                    false ->
                        S13
                end,
                S16 = maps:put(v_j, (maps:get(v_j, S14) + 1), S14),
                S16
            end),
            S17 = maps:put(v_i, (maps:get(v_i, S10) + 1), S10),
            S17
        end),
        throw({done, maps:get(v_ans, S5)})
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
