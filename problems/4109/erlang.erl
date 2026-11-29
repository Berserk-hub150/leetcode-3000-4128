-spec count_suffix([integer()], [integer()]) -> [integer()].
count_suffix(ArgNumsInput, ArgTargetInput) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    ArgTarget = list_to_tuple(ArgTargetInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = maps:put(v_m, tuple_size(ArgTarget), S2),
        S4 = maps:put(v_size, ((maps:get(v_n, S3) + maps:get(v_m, S3)) + 1), S3),
        S5 = maps:put(v_seq, new_array(maps:get(v_size, S4), 0), S4),
        S6 = maps:put(v_keys, new_array((maps:get(v_n, S5) + maps:get(v_m, S5)), 0), S5),
        S7 = maps:put(v_i, 0, S6),
        S8 = run_loop(1, S7, fun(S9) -> (maps:get(v_i, S9) < maps:get(v_n, S9)) end, fun(S9) ->
            S10 = begin atomics:put(maps:get(v_seq, S9), (maps:get(v_i, S9))+1, element((maps:get(v_i, S9))+1, ArgNums)), S9 end,
            S11 = begin atomics:put(maps:get(v_keys, S10), (maps:get(v_i, S10))+1, element((maps:get(v_i, S10))+1, ArgNums)), S10 end,
            S12 = maps:put(v_i, (maps:get(v_i, S11) + 1), S11),
            S12
        end),
        S13 = begin atomics:put(maps:get(v_seq, S8), (maps:get(v_n, S8))+1, (-9000000000000000)), S8 end,
        S14 = maps:put(v_i, 0, S13),
        S15 = run_loop(2, S14, fun(S16) -> (maps:get(v_i, S16) < maps:get(v_m, S16)) end, fun(S16) ->
            S17 = begin atomics:put(maps:get(v_seq, S16), (((maps:get(v_n, S16) + 1) + maps:get(v_i, S16)))+1, element((maps:get(v_i, S16))+1, ArgTarget)), S16 end,
            S18 = begin atomics:put(maps:get(v_keys, S17), ((maps:get(v_n, S17) + maps:get(v_i, S17)))+1, element((maps:get(v_i, S17))+1, ArgTarget)), S17 end,
            S19 = maps:put(v_i, (maps:get(v_i, S18) + 1), S18),
            S19
        end),
        S20 = maps:put(v_ks, (maps:get(v_n, S15) + maps:get(v_m, S15)), S15),
        S21 = maps:put(v_scratch, new_array(maps:get(v_ks, S20), 0), S20),
        S22 = maps:put(v_zwidth, 1, S21),
        S23 = run_loop(3, S22, fun(S24) -> (maps:get(v_zwidth, S24) < maps:get(v_ks, S24)) end, fun(S24) ->
            S25 = maps:put(v_zbase, 0, S24),
            S26 = run_loop(4, S25, fun(S27) -> (maps:get(v_zbase, S27) < maps:get(v_ks, S27)) end, fun(S27) ->
                S28 = maps:put(v_zmid, erlang:min(maps:get(v_ks, S27), (maps:get(v_zbase, S27) + maps:get(v_zwidth, S27))), S27),
                S29 = maps:put(v_zend, erlang:min(maps:get(v_ks, S28), (maps:get(v_zbase, S28) + (2 * maps:get(v_zwidth, S28)))), S28),
                S30 = maps:put(v_zi, maps:get(v_zbase, S29), S29),
                S31 = maps:put(v_zj, maps:get(v_zmid, S30), S30),
                S32 = maps:put(v_zk, maps:get(v_zbase, S31), S31),
                S33 = run_loop(5, S32, fun(S34) -> (maps:get(v_zk, S34) < maps:get(v_zend, S34)) end, fun(S34) ->
                    S35 = case ((maps:get(v_zj, S34) >= maps:get(v_zend, S34)) orelse ((maps:get(v_zi, S34) < maps:get(v_zmid, S34)) andalso (atomics:get(maps:get(v_keys, S34), (maps:get(v_zi, S34))+1) =< atomics:get(maps:get(v_keys, S34), (maps:get(v_zj, S34))+1)))) of
                        true ->
                            S36 = begin atomics:put(maps:get(v_scratch, S34), (maps:get(v_zk, S34))+1, atomics:get(maps:get(v_keys, S34), (maps:get(v_zi, S34))+1)), S34 end,
                            S37 = maps:put(v_zi, (maps:get(v_zi, S36) + 1), S36),
                            S37;
                        false ->
                            S38 = begin atomics:put(maps:get(v_scratch, S34), (maps:get(v_zk, S34))+1, atomics:get(maps:get(v_keys, S34), (maps:get(v_zj, S34))+1)), S34 end,
                            S39 = maps:put(v_zj, (maps:get(v_zj, S38) + 1), S38),
                            S39
                    end,
                    S40 = maps:put(v_zk, (maps:get(v_zk, S35) + 1), S35),
                    S40
                end),
                S41 = maps:put(v_zbase, (maps:get(v_zbase, S33) + (2 * maps:get(v_zwidth, S33))), S33),
                S41
            end),
            S42 = maps:put(v_zi, 0, S26),
            S43 = run_loop(6, S42, fun(S44) -> (maps:get(v_zi, S44) < maps:get(v_ks, S44)) end, fun(S44) ->
                S45 = begin atomics:put(maps:get(v_keys, S44), (maps:get(v_zi, S44))+1, atomics:get(maps:get(v_scratch, S44), (maps:get(v_zi, S44))+1)), S44 end,
                S46 = maps:put(v_zi, (maps:get(v_zi, S45) + 1), S45),
                S46
            end),
            S47 = maps:put(v_zwidth, (maps:get(v_zwidth, S43) * 2), S43),
            S47
        end),
        S48 = maps:put(v_z, new_array(maps:get(v_size, S23), 0), S23),
        S49 = maps:put(v_l, 0, S48),
        S50 = maps:put(v_r, 0, S49),
        S51 = maps:put(v_i, 1, S50),
        S52 = run_loop(7, S51, fun(S53) -> (maps:get(v_i, S53) < maps:get(v_size, S53)) end, fun(S53) ->
            S54 = case (maps:get(v_i, S53) =< maps:get(v_r, S53)) of
                true ->
                    S55 = begin atomics:put(maps:get(v_z, S53), (maps:get(v_i, S53))+1, erlang:min(((maps:get(v_r, S53) - maps:get(v_i, S53)) + 1), atomics:get(maps:get(v_z, S53), ((maps:get(v_i, S53) - maps:get(v_l, S53)))+1))), S53 end,
                    S55;
                false ->
                    S53
            end,
            S56 = run_loop(8, S54, fun(S57) -> (((maps:get(v_i, S57) + atomics:get(maps:get(v_z, S57), (maps:get(v_i, S57))+1)) < maps:get(v_size, S57)) andalso (atomics:get(maps:get(v_seq, S57), (atomics:get(maps:get(v_z, S57), (maps:get(v_i, S57))+1))+1) =:= atomics:get(maps:get(v_seq, S57), ((maps:get(v_i, S57) + atomics:get(maps:get(v_z, S57), (maps:get(v_i, S57))+1)))+1))) end, fun(S57) ->
                S58 = begin atomics:put(maps:get(v_z, S57), (maps:get(v_i, S57))+1, (atomics:get(maps:get(v_z, S57), (maps:get(v_i, S57))+1) + 1)), S57 end,
                S58
            end),
            S59 = case (((maps:get(v_i, S56) + atomics:get(maps:get(v_z, S56), (maps:get(v_i, S56))+1)) - 1) > maps:get(v_r, S56)) of
                true ->
                    S60 = maps:put(v_l, maps:get(v_i, S56), S56),
                    S61 = maps:put(v_r, ((maps:get(v_i, S60) + atomics:get(maps:get(v_z, S60), (maps:get(v_i, S60))+1)) - 1), S60),
                    S61;
                false ->
                    S56
            end,
            S62 = maps:put(v_i, (maps:get(v_i, S59) + 1), S59),
            S62
        end),
        S63 = maps:put(v_freq, new_array(maps:get(v_ks, S52), 0), S52),
        S64 = maps:put(v_nonzero, 0, S63),
        S65 = maps:put(v_i, 0, S64),
        S66 = run_loop(9, S65, fun(S67) -> (maps:get(v_i, S67) < maps:get(v_n, S67)) end, fun(S67) ->
            S68 = maps:put(v_x, element((maps:get(v_i, S67))+1, ArgNums), S67),
            S69 = maps:put(v_qalo, 0, S68),
            S70 = maps:put(v_qahi, maps:get(v_ks, S69), S69),
            S71 = run_loop(10, S70, fun(S72) -> (maps:get(v_qalo, S72) < maps:get(v_qahi, S72)) end, fun(S72) ->
                S73 = maps:put(v_qamid, ((maps:get(v_qalo, S72) + maps:get(v_qahi, S72)) div 2), S72),
                S74 = case (atomics:get(maps:get(v_keys, S73), (maps:get(v_qamid, S73))+1) < maps:get(v_x, S73)) of
                    true ->
                        S75 = maps:put(v_qalo, (maps:get(v_qamid, S73) + 1), S73),
                        S75;
                    false ->
                        S76 = maps:put(v_qahi, maps:get(v_qamid, S73), S73),
                        S76
                end,
                S74
            end),
            S77 = maps:put(v_idx, maps:get(v_qalo, S71), S71),
            S78 = case (atomics:get(maps:get(v_freq, S77), (maps:get(v_idx, S77))+1) =:= 0) of
                true ->
                    S79 = maps:put(v_nonzero, (maps:get(v_nonzero, S77) + 1), S77),
                    S79;
                false ->
                    S77
            end,
            S80 = begin atomics:put(maps:get(v_freq, S78), (maps:get(v_idx, S78))+1, (atomics:get(maps:get(v_freq, S78), (maps:get(v_idx, S78))+1) + 1)), S78 end,
            S81 = maps:put(v_i, (maps:get(v_i, S80) + 1), S80),
            S81
        end),
        S82 = maps:put(v_out, new_array(erlang:max(0, ((maps:get(v_m, S66) - maps:get(v_n, S66)) + 1)), 0), S66),
        S83 = maps:put(v_count, 0, S82),
        S84 = maps:put(v_lo, 0, S83),
        S85 = maps:put(v_i, 0, S84),
        S86 = run_loop(11, S85, fun(S87) -> (maps:get(v_i, S87) < maps:get(v_m, S87)) end, fun(S87) ->
            S88 = maps:put(v_x, element((maps:get(v_i, S87))+1, ArgTarget), S87),
            S89 = case ((maps:get(v_i, S88) > 0) andalso (element(((maps:get(v_i, S88) - 1))+1, ArgTarget) < maps:get(v_x, S88))) of
                true ->
                    S90 = maps:put(v_lo, maps:get(v_i, S88), S88),
                    S90;
                false ->
                    S88
            end,
            S91 = maps:put(v_qblo, 0, S89),
            S92 = maps:put(v_qbhi, maps:get(v_ks, S91), S91),
            S93 = run_loop(12, S92, fun(S94) -> (maps:get(v_qblo, S94) < maps:get(v_qbhi, S94)) end, fun(S94) ->
                S95 = maps:put(v_qbmid, ((maps:get(v_qblo, S94) + maps:get(v_qbhi, S94)) div 2), S94),
                S96 = case (atomics:get(maps:get(v_keys, S95), (maps:get(v_qbmid, S95))+1) < maps:get(v_x, S95)) of
                    true ->
                        S97 = maps:put(v_qblo, (maps:get(v_qbmid, S95) + 1), S95),
                        S97;
                    false ->
                        S98 = maps:put(v_qbhi, maps:get(v_qbmid, S95), S95),
                        S98
                end,
                S96
            end),
            S99 = maps:put(v_idx, maps:get(v_qblo, S93), S93),
            S100 = case (atomics:get(maps:get(v_freq, S99), (maps:get(v_idx, S99))+1) =:= 0) of
                true ->
                    S101 = maps:put(v_nonzero, (maps:get(v_nonzero, S99) + 1), S99),
                    S101;
                false ->
                    S99
            end,
            S102 = begin atomics:put(maps:get(v_freq, S100), (maps:get(v_idx, S100))+1, (atomics:get(maps:get(v_freq, S100), (maps:get(v_idx, S100))+1) - 1)), S100 end,
            S103 = case (atomics:get(maps:get(v_freq, S102), (maps:get(v_idx, S102))+1) =:= 0) of
                true ->
                    S104 = maps:put(v_nonzero, (maps:get(v_nonzero, S102) - 1), S102),
                    S104;
                false ->
                    S102
            end,
            S105 = maps:put(v_start, ((maps:get(v_i, S103) - maps:get(v_n, S103)) + 1), S103),
            S106 = case (maps:get(v_start, S105) >= 0) of
                true ->
                    S107 = case (maps:get(v_nonzero, S105) =:= 0) of
                        true ->
                            S108 = begin atomics:put(maps:get(v_out, S105), (maps:get(v_count, S105))+1, erlang:max(0, ((erlang:min(atomics:get(maps:get(v_z, S105), (((maps:get(v_n, S105) + 1) + maps:get(v_start, S105)))+1), (maps:get(v_n, S105) - 1)) - erlang:max((maps:get(v_lo, S105) - maps:get(v_start, S105)), 0)) + 1))), S105 end,
                            S108;
                        false ->
                            S105
                    end,
                    S109 = maps:put(v_count, (maps:get(v_count, S107) + 1), S107),
                    S110 = maps:put(v_x, element((maps:get(v_start, S109))+1, ArgTarget), S109),
                    S111 = maps:put(v_qclo, 0, S110),
                    S112 = maps:put(v_qchi, maps:get(v_ks, S111), S111),
                    S113 = run_loop(13, S112, fun(S114) -> (maps:get(v_qclo, S114) < maps:get(v_qchi, S114)) end, fun(S114) ->
                        S115 = maps:put(v_qcmid, ((maps:get(v_qclo, S114) + maps:get(v_qchi, S114)) div 2), S114),
                        S116 = case (atomics:get(maps:get(v_keys, S115), (maps:get(v_qcmid, S115))+1) < maps:get(v_x, S115)) of
                            true ->
                                S117 = maps:put(v_qclo, (maps:get(v_qcmid, S115) + 1), S115),
                                S117;
                            false ->
                                S118 = maps:put(v_qchi, maps:get(v_qcmid, S115), S115),
                                S118
                        end,
                        S116
                    end),
                    S119 = maps:put(v_idx, maps:get(v_qclo, S113), S113),
                    S120 = case (atomics:get(maps:get(v_freq, S119), (maps:get(v_idx, S119))+1) =:= 0) of
                        true ->
                            S121 = maps:put(v_nonzero, (maps:get(v_nonzero, S119) + 1), S119),
                            S121;
                        false ->
                            S119
                    end,
                    S122 = begin atomics:put(maps:get(v_freq, S120), (maps:get(v_idx, S120))+1, (atomics:get(maps:get(v_freq, S120), (maps:get(v_idx, S120))+1) + 1)), S120 end,
                    S123 = case (atomics:get(maps:get(v_freq, S122), (maps:get(v_idx, S122))+1) =:= 0) of
                        true ->
                            S124 = maps:put(v_nonzero, (maps:get(v_nonzero, S122) - 1), S122),
                            S124;
                        false ->
                            S122
                    end,
                    S123;
                false ->
                    S105
            end,
            S125 = maps:put(v_i, (maps:get(v_i, S106) + 1), S106),
            S125
        end),
        throw({done, [atomics:get(maps:get(v_out, S86), RI+1) || RI <- lists:seq(0, maps:get(v_count, S86)-1)]})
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
