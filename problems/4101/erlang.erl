-spec find_disappeared_numbers([integer()], integer(), integer()) -> [[integer()]].
find_disappeared_numbers(ArgNumsInput, ArgLower, ArgUpper) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = maps:put(v_a, new_array(maps:get(v_n, S2), 0), S2),
        S4 = maps:put(v_i, 0, S3),
        S5 = run_loop(1, S4, fun(S6) -> (maps:get(v_i, S6) < maps:get(v_n, S6)) end, fun(S6) ->
            S7 = begin atomics:put(maps:get(v_a, S6), (maps:get(v_i, S6))+1, element((maps:get(v_i, S6))+1, ArgNums)), S6 end,
            S8 = maps:put(v_i, (maps:get(v_i, S7) + 1), S7),
            S8
        end),
        S9 = maps:put(v_scratch, new_array(maps:get(v_n, S5), 0), S5),
        S10 = maps:put(v_zwidth, 1, S9),
        S11 = run_loop(2, S10, fun(S12) -> (maps:get(v_zwidth, S12) < maps:get(v_n, S12)) end, fun(S12) ->
            S13 = maps:put(v_zbase, 0, S12),
            S14 = run_loop(3, S13, fun(S15) -> (maps:get(v_zbase, S15) < maps:get(v_n, S15)) end, fun(S15) ->
                S16 = maps:put(v_zmid, erlang:min(maps:get(v_n, S15), (maps:get(v_zbase, S15) + maps:get(v_zwidth, S15))), S15),
                S17 = maps:put(v_zend, erlang:min(maps:get(v_n, S16), (maps:get(v_zbase, S16) + (2 * maps:get(v_zwidth, S16)))), S16),
                S18 = maps:put(v_zi, maps:get(v_zbase, S17), S17),
                S19 = maps:put(v_zj, maps:get(v_zmid, S18), S18),
                S20 = maps:put(v_zk, maps:get(v_zbase, S19), S19),
                S21 = run_loop(4, S20, fun(S22) -> (maps:get(v_zk, S22) < maps:get(v_zend, S22)) end, fun(S22) ->
                    S23 = case ((maps:get(v_zj, S22) >= maps:get(v_zend, S22)) orelse ((maps:get(v_zi, S22) < maps:get(v_zmid, S22)) andalso (atomics:get(maps:get(v_a, S22), (maps:get(v_zi, S22))+1) =< atomics:get(maps:get(v_a, S22), (maps:get(v_zj, S22))+1)))) of
                        true ->
                            S24 = begin atomics:put(maps:get(v_scratch, S22), (maps:get(v_zk, S22))+1, atomics:get(maps:get(v_a, S22), (maps:get(v_zi, S22))+1)), S22 end,
                            S25 = maps:put(v_zi, (maps:get(v_zi, S24) + 1), S24),
                            S25;
                        false ->
                            S26 = begin atomics:put(maps:get(v_scratch, S22), (maps:get(v_zk, S22))+1, atomics:get(maps:get(v_a, S22), (maps:get(v_zj, S22))+1)), S22 end,
                            S27 = maps:put(v_zj, (maps:get(v_zj, S26) + 1), S26),
                            S27
                    end,
                    S28 = maps:put(v_zk, (maps:get(v_zk, S23) + 1), S23),
                    S28
                end),
                S29 = maps:put(v_zbase, (maps:get(v_zbase, S21) + (2 * maps:get(v_zwidth, S21))), S21),
                S29
            end),
            S30 = maps:put(v_zi, 0, S14),
            S31 = run_loop(5, S30, fun(S32) -> (maps:get(v_zi, S32) < maps:get(v_n, S32)) end, fun(S32) ->
                S33 = begin atomics:put(maps:get(v_a, S32), (maps:get(v_zi, S32))+1, atomics:get(maps:get(v_scratch, S32), (maps:get(v_zi, S32))+1)), S32 end,
                S34 = maps:put(v_zi, (maps:get(v_zi, S33) + 1), S33),
                S34
            end),
            S35 = maps:put(v_zwidth, (maps:get(v_zwidth, S31) * 2), S31),
            S35
        end),
        S36 = maps:put(v_out, new_array((2 * (maps:get(v_n, S11) + 1)), 0), S11),
        S37 = maps:put(v_count, 0, S36),
        S38 = maps:put(v_pre, ArgLower, S37),
        S39 = maps:put(v_i, 0, S38),
        S40 = run_loop(6, S39, fun(S41) -> (maps:get(v_i, S41) < maps:get(v_n, S41)) end, fun(S41) ->
            S42 = maps:put(v_x, atomics:get(maps:get(v_a, S41), (maps:get(v_i, S41))+1), S41),
            S43 = case ((maps:get(v_x, S42) >= ArgLower) andalso (maps:get(v_x, S42) =< ArgUpper)) of
                true ->
                    S44 = case (maps:get(v_x, S42) > maps:get(v_pre, S42)) of
                        true ->
                            S45 = begin atomics:put(maps:get(v_out, S42), ((2 * maps:get(v_count, S42)))+1, maps:get(v_pre, S42)), S42 end,
                            S46 = begin atomics:put(maps:get(v_out, S45), (((2 * maps:get(v_count, S45)) + 1))+1, (maps:get(v_x, S45) - 1)), S45 end,
                            S47 = maps:put(v_count, (maps:get(v_count, S46) + 1), S46),
                            S47;
                        false ->
                            S42
                    end,
                    S48 = maps:put(v_pre, erlang:max(maps:get(v_pre, S44), (maps:get(v_x, S44) + 1)), S44),
                    S48;
                false ->
                    S42
            end,
            S49 = maps:put(v_i, (maps:get(v_i, S43) + 1), S43),
            S49
        end),
        S50 = case (maps:get(v_pre, S40) =< ArgUpper) of
            true ->
                S51 = begin atomics:put(maps:get(v_out, S40), ((2 * maps:get(v_count, S40)))+1, maps:get(v_pre, S40)), S40 end,
                S52 = begin atomics:put(maps:get(v_out, S51), (((2 * maps:get(v_count, S51)) + 1))+1, ArgUpper), S51 end,
                S53 = maps:put(v_count, (maps:get(v_count, S52) + 1), S52),
                S53;
            false ->
                S40
        end,
        throw({done, [[atomics:get(maps:get(v_out, S50),2*RI+1),atomics:get(maps:get(v_out, S50),2*RI+2)] || RI <- lists:seq(0, maps:get(v_count, S50)-1)]})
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
