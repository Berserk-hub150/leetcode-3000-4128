-spec count_consistent([integer()]) -> integer().
count_consistent(ArgNumsInput) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = maps:put(v_left, new_array(maps:get(v_n, S2), (-1)), S2),
        S4 = maps:put(v_st, new_array(maps:get(v_n, S3), 0), S3),
        S5 = maps:put(v_top, 0, S4),
        S6 = maps:put(v_i, 0, S5),
        S7 = run_loop(1, S6, fun(S8) -> (maps:get(v_i, S8) < maps:get(v_n, S8)) end, fun(S8) ->
            S9 = maps:put(v_x, element((maps:get(v_i, S8))+1, ArgNums), S8),
            S10 = run_loop(2, S9, fun(S11) -> ((maps:get(v_top, S11) > 0) andalso ((element((atomics:get(maps:get(v_st, S11), ((maps:get(v_top, S11) - 1))+1))+1, ArgNums) band maps:get(v_x, S11)) =:= maps:get(v_x, S11))) end, fun(S11) ->
                S12 = maps:put(v_top, (maps:get(v_top, S11) - 1), S11),
                S12
            end),
            S13 = case (maps:get(v_top, S10) > 0) of
                true ->
                    S14 = begin atomics:put(maps:get(v_left, S10), (maps:get(v_i, S10))+1, atomics:get(maps:get(v_st, S10), ((maps:get(v_top, S10) - 1))+1)), S10 end,
                    S14;
                false ->
                    S10
            end,
            S15 = begin atomics:put(maps:get(v_st, S13), (maps:get(v_top, S13))+1, maps:get(v_i, S13)), S13 end,
            S16 = maps:put(v_top, (maps:get(v_top, S15) + 1), S15),
            S17 = maps:put(v_i, (maps:get(v_i, S16) + 1), S16),
            S17
        end),
        S18 = maps:put(v_top, 0, S7),
        S19 = maps:put(v_ans, 0, S18),
        S20 = maps:put(v_i, (maps:get(v_n, S19) - 1), S19),
        S21 = run_loop(3, S20, fun(S22) -> (maps:get(v_i, S22) >= 0) end, fun(S22) ->
            S23 = maps:put(v_x, element((maps:get(v_i, S22))+1, ArgNums), S22),
            S24 = run_loop(4, S23, fun(S25) -> ((maps:get(v_top, S25) > 0) andalso (element((atomics:get(maps:get(v_st, S25), ((maps:get(v_top, S25) - 1))+1))+1, ArgNums) =/= maps:get(v_x, S25)) andalso ((element((atomics:get(maps:get(v_st, S25), ((maps:get(v_top, S25) - 1))+1))+1, ArgNums) band maps:get(v_x, S25)) =:= maps:get(v_x, S25))) end, fun(S25) ->
                S26 = maps:put(v_top, (maps:get(v_top, S25) - 1), S25),
                S26
            end),
            S27 = maps:put(v_right, maps:get(v_n, S24), S24),
            S28 = case (maps:get(v_top, S27) > 0) of
                true ->
                    S29 = maps:put(v_right, atomics:get(maps:get(v_st, S27), ((maps:get(v_top, S27) - 1))+1), S27),
                    S29;
                false ->
                    S27
            end,
            S30 = maps:put(v_ans, (maps:get(v_ans, S28) + ((maps:get(v_i, S28) - atomics:get(maps:get(v_left, S28), (maps:get(v_i, S28))+1)) * (maps:get(v_right, S28) - maps:get(v_i, S28)))), S28),
            S31 = begin atomics:put(maps:get(v_st, S30), (maps:get(v_top, S30))+1, maps:get(v_i, S30)), S30 end,
            S32 = maps:put(v_top, (maps:get(v_top, S31) + 1), S31),
            S33 = maps:put(v_i, (maps:get(v_i, S32) - 1), S32),
            S33
        end),
        throw({done, maps:get(v_ans, S21)})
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
