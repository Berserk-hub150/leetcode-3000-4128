-spec maximum_length([integer()], integer()) -> integer().
maximum_length(ArgNumsInput, ArgK) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = maps:put(v_a, new_array(maps:get(v_n, S2), 0), S2),
        S4 = maps:put(v_i, 0, S3),
        S5 = run_loop(1, S4, fun(S6) -> (maps:get(v_i, S6) < maps:get(v_n, S6)) end, fun(S6) ->
            S7 = begin atomics:put(maps:get(v_a, S6), (maps:get(v_i, S6))+1, (element((maps:get(v_i, S6))+1, ArgNums) rem ArgK)), S6 end,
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
        S36 = maps:put(v_dp, new_array(maps:get(v_n, S11), 0), S11),
        S37 = maps:put(v_ans, 1, S36),
        S38 = maps:put(v_i, 0, S37),
        S39 = run_loop(6, S38, fun(S40) -> (maps:get(v_i, S40) < maps:get(v_n, S40)) end, fun(S40) ->
            S41 = maps:put(v_x, (element((maps:get(v_i, S40))+1, ArgNums) rem ArgK), S40),
            S42 = maps:put(v_y, ((ArgK - maps:get(v_x, S41)) rem ArgK), S41),
            S43 = maps:put(v_qalo, 0, S42),
            S44 = maps:put(v_qahi, maps:get(v_n, S43), S43),
            S45 = run_loop(7, S44, fun(S46) -> (maps:get(v_qalo, S46) < maps:get(v_qahi, S46)) end, fun(S46) ->
                S47 = maps:put(v_qamid, ((maps:get(v_qalo, S46) + maps:get(v_qahi, S46)) div 2), S46),
                S48 = case (atomics:get(maps:get(v_a, S47), (maps:get(v_qamid, S47))+1) < maps:get(v_x, S47)) of
                    true ->
                        S49 = maps:put(v_qalo, (maps:get(v_qamid, S47) + 1), S47),
                        S49;
                    false ->
                        S50 = maps:put(v_qahi, maps:get(v_qamid, S47), S47),
                        S50
                end,
                S48
            end),
            S51 = maps:put(v_idx, maps:get(v_qalo, S45), S45),
            S52 = maps:put(v_qblo, 0, S51),
            S53 = maps:put(v_qbhi, maps:get(v_n, S52), S52),
            S54 = run_loop(8, S53, fun(S55) -> (maps:get(v_qblo, S55) < maps:get(v_qbhi, S55)) end, fun(S55) ->
                S56 = maps:put(v_qbmid, ((maps:get(v_qblo, S55) + maps:get(v_qbhi, S55)) div 2), S55),
                S57 = case (atomics:get(maps:get(v_a, S56), (maps:get(v_qbmid, S56))+1) < maps:get(v_y, S56)) of
                    true ->
                        S58 = maps:put(v_qblo, (maps:get(v_qbmid, S56) + 1), S56),
                        S58;
                    false ->
                        S59 = maps:put(v_qbhi, maps:get(v_qbmid, S56), S56),
                        S59
                end,
                S57
            end),
            S60 = maps:put(v_j, maps:get(v_qblo, S54), S54),
            S61 = maps:put(v_v, 1, S60),
            S62 = case ((maps:get(v_j, S61) < maps:get(v_n, S61)) andalso (atomics:get(maps:get(v_a, S61), (maps:get(v_j, S61))+1) =:= maps:get(v_y, S61))) of
                true ->
                    S63 = maps:put(v_v, (atomics:get(maps:get(v_dp, S61), (maps:get(v_j, S61))+1) + 1), S61),
                    S63;
                false ->
                    S61
            end,
            S64 = begin atomics:put(maps:get(v_dp, S62), (maps:get(v_idx, S62))+1, erlang:max(atomics:get(maps:get(v_dp, S62), (maps:get(v_idx, S62))+1), maps:get(v_v, S62))), S62 end,
            S65 = maps:put(v_ans, erlang:max(maps:get(v_ans, S64), maps:get(v_v, S64)), S64),
            S66 = maps:put(v_i, (maps:get(v_i, S65) + 1), S65),
            S66
        end),
        throw({done, maps:get(v_ans, S39)})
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
