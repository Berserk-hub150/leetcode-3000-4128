-spec min_operations([integer()], [integer()], integer()) -> integer().
min_operations(ArgNumsInput, ArgLockedInput, ArgK) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    ArgLocked = list_to_tuple(ArgLockedInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = maps:put(v_bit, new_array((maps:get(v_n, S2) + 1), 0), S2),
        S4 = maps:put(v_inv, 0, S3),
        S5 = maps:put(v_i, (maps:get(v_n, S4) - 1), S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_i, S7) >= 0) end, fun(S7) ->
            S8 = maps:put(v_x, (element((maps:get(v_i, S7))+1, ArgNums) - 1), S7),
            S9 = run_loop(2, S8, fun(S10) -> (maps:get(v_x, S10) > 0) end, fun(S10) ->
                S11 = maps:put(v_inv, (maps:get(v_inv, S10) + atomics:get(maps:get(v_bit, S10), (maps:get(v_x, S10))+1)), S10),
                S12 = maps:put(v_x, (maps:get(v_x, S11) - (maps:get(v_x, S11) band (-maps:get(v_x, S11)))), S11),
                S12
            end),
            S13 = maps:put(v_x, element((maps:get(v_i, S9))+1, ArgNums), S9),
            S14 = run_loop(3, S13, fun(S15) -> (maps:get(v_x, S15) =< maps:get(v_n, S15)) end, fun(S15) ->
                S16 = begin atomics:put(maps:get(v_bit, S15), (maps:get(v_x, S15))+1, (atomics:get(maps:get(v_bit, S15), (maps:get(v_x, S15))+1) + 1)), S15 end,
                S17 = maps:put(v_x, (maps:get(v_x, S16) + (maps:get(v_x, S16) band (-maps:get(v_x, S16)))), S16),
                S17
            end),
            S18 = maps:put(v_i, (maps:get(v_i, S14) - 1), S14),
            S18
        end),
        S19 = maps:put(v_cnt, 0, S6),
        S20 = maps:put(v_mx, 0, S19),
        S21 = maps:put(v_start, 0, S20),
        S22 = maps:put(v_i, 0, S21),
        S23 = run_loop(4, S22, fun(S24) -> (maps:get(v_i, S24) < maps:get(v_n, S24)) end, fun(S24) ->
            S25 = maps:put(v_mx, erlang:max(maps:get(v_mx, S24), element((maps:get(v_i, S24))+1, ArgNums)), S24),
            S26 = case (maps:get(v_mx, S25) =:= (maps:get(v_i, S25) + 1)) of
                true ->
                    S27 = case (maps:get(v_i, S25) > maps:get(v_start, S25)) of
                        true ->
                            S28 = maps:put(v_j, maps:get(v_start, S25), S25),
                            S29 = run_loop(5, S28, fun(S30) -> (maps:get(v_j, S30) =< maps:get(v_i, S30)) end, fun(S30) ->
                                S31 = maps:put(v_cnt, (maps:get(v_cnt, S30) + element((maps:get(v_j, S30))+1, ArgLocked)), S30),
                                S32 = maps:put(v_j, (maps:get(v_j, S31) + 1), S31),
                                S32
                            end),
                            S29;
                        false ->
                            S25
                    end,
                    S33 = maps:put(v_start, (maps:get(v_i, S27) + 1), S27),
                    S33;
                false ->
                    S25
            end,
            S34 = maps:put(v_i, (maps:get(v_i, S26) + 1), S26),
            S34
        end),
        S35 = case (maps:get(v_cnt, S23) > ArgK) of
            true ->
                throw({done, (-1)});
            false ->
                S23
        end,
        throw({done, (maps:get(v_cnt, S35) + maps:get(v_inv, S35))})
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
