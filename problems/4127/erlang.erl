-spec max_revenue([integer()], [integer()], integer(), integer()) -> integer().
max_revenue(ArgPositionsInput, ArgRevenueInput, ArgGap, ArgBoost) ->
    ArgPositions = list_to_tuple(ArgPositionsInput),
    ArgRevenue = list_to_tuple(ArgRevenueInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgPositions), S1),
        S3 = maps:put(v_x, new_array(maps:get(v_n, S2), 0), S2),
        S4 = maps:put(v_a, new_array(maps:get(v_n, S3), 0), S3),
        S5 = maps:put(v_i, 0, S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_i, S7) < maps:get(v_n, S7)) end, fun(S7) ->
            S8 = begin atomics:put(maps:get(v_x, S7), (maps:get(v_i, S7))+1, element((maps:get(v_i, S7))+1, ArgPositions)), S7 end,
            S9 = begin atomics:put(maps:get(v_a, S8), (maps:get(v_i, S8))+1, element((maps:get(v_i, S8))+1, ArgRevenue)), S8 end,
            S10 = maps:put(v_i, (maps:get(v_i, S9) + 1), S9),
            S10
        end),
        S11 = maps:put(v_sx, new_array(maps:get(v_n, S6), 0), S6),
        S12 = maps:put(v_sa, new_array(maps:get(v_n, S11), 0), S11),
        S13 = maps:put(v_width, 1, S12),
        S14 = run_loop(2, S13, fun(S15) -> (maps:get(v_width, S15) < maps:get(v_n, S15)) end, fun(S15) ->
            S16 = maps:put(v_base, 0, S15),
            S17 = run_loop(3, S16, fun(S18) -> (maps:get(v_base, S18) < maps:get(v_n, S18)) end, fun(S18) ->
                S19 = maps:put(v_mid, erlang:min(maps:get(v_n, S18), (maps:get(v_base, S18) + maps:get(v_width, S18))), S18),
                S20 = maps:put(v_end, erlang:min(maps:get(v_n, S19), (maps:get(v_base, S19) + (2 * maps:get(v_width, S19)))), S19),
                S21 = maps:put(v_i, maps:get(v_base, S20), S20),
                S22 = maps:put(v_j, maps:get(v_mid, S21), S21),
                S23 = maps:put(v_k, maps:get(v_base, S22), S22),
                S24 = run_loop(4, S23, fun(S25) -> (maps:get(v_k, S25) < maps:get(v_end, S25)) end, fun(S25) ->
                    S26 = case ((maps:get(v_j, S25) >= maps:get(v_end, S25)) orelse ((maps:get(v_i, S25) < maps:get(v_mid, S25)) andalso (atomics:get(maps:get(v_x, S25), (maps:get(v_i, S25))+1) =< atomics:get(maps:get(v_x, S25), (maps:get(v_j, S25))+1)))) of
                        true ->
                            S27 = begin atomics:put(maps:get(v_sx, S25), (maps:get(v_k, S25))+1, atomics:get(maps:get(v_x, S25), (maps:get(v_i, S25))+1)), S25 end,
                            S28 = begin atomics:put(maps:get(v_sa, S27), (maps:get(v_k, S27))+1, atomics:get(maps:get(v_a, S27), (maps:get(v_i, S27))+1)), S27 end,
                            S29 = maps:put(v_i, (maps:get(v_i, S28) + 1), S28),
                            S29;
                        false ->
                            S30 = begin atomics:put(maps:get(v_sx, S25), (maps:get(v_k, S25))+1, atomics:get(maps:get(v_x, S25), (maps:get(v_j, S25))+1)), S25 end,
                            S31 = begin atomics:put(maps:get(v_sa, S30), (maps:get(v_k, S30))+1, atomics:get(maps:get(v_a, S30), (maps:get(v_j, S30))+1)), S30 end,
                            S32 = maps:put(v_j, (maps:get(v_j, S31) + 1), S31),
                            S32
                    end,
                    S33 = maps:put(v_k, (maps:get(v_k, S26) + 1), S26),
                    S33
                end),
                S34 = maps:put(v_base, (maps:get(v_base, S24) + (2 * maps:get(v_width, S24))), S24),
                S34
            end),
            S35 = maps:put(v_i, 0, S17),
            S36 = run_loop(5, S35, fun(S37) -> (maps:get(v_i, S37) < maps:get(v_n, S37)) end, fun(S37) ->
                S38 = begin atomics:put(maps:get(v_x, S37), (maps:get(v_i, S37))+1, atomics:get(maps:get(v_sx, S37), (maps:get(v_i, S37))+1)), S37 end,
                S39 = begin atomics:put(maps:get(v_a, S38), (maps:get(v_i, S38))+1, atomics:get(maps:get(v_sa, S38), (maps:get(v_i, S38))+1)), S38 end,
                S40 = maps:put(v_i, (maps:get(v_i, S39) + 1), S39),
                S40
            end),
            S41 = maps:put(v_width, (maps:get(v_width, S36) * 2), S36),
            S41
        end),
        S42 = maps:put(v_pre, new_array((maps:get(v_n, S14) + 1), 0), S14),
        S43 = maps:put(v_suf, new_array((maps:get(v_n, S42) + 1), 0), S42),
        S44 = maps:put(v_i, 0, S43),
        S45 = run_loop(6, S44, fun(S46) -> (maps:get(v_i, S46) < maps:get(v_n, S46)) end, fun(S46) ->
            S47 = maps:put(v_lo, 0, S46),
            S48 = maps:put(v_hi, maps:get(v_i, S47), S47),
            S49 = run_loop(7, S48, fun(S50) -> (maps:get(v_lo, S50) < maps:get(v_hi, S50)) end, fun(S50) ->
                S51 = maps:put(v_mid, ((maps:get(v_lo, S50) + maps:get(v_hi, S50)) div 2), S50),
                S52 = case (atomics:get(maps:get(v_x, S51), (maps:get(v_mid, S51))+1) =< (atomics:get(maps:get(v_x, S51), (maps:get(v_i, S51))+1) - ArgGap)) of
                    true ->
                        S53 = maps:put(v_lo, (maps:get(v_mid, S51) + 1), S51),
                        S53;
                    false ->
                        S54 = maps:put(v_hi, maps:get(v_mid, S51), S51),
                        S54
                end,
                S52
            end),
            S55 = begin atomics:put(maps:get(v_pre, S49), ((maps:get(v_i, S49) + 1))+1, erlang:max(atomics:get(maps:get(v_pre, S49), (maps:get(v_i, S49))+1), (atomics:get(maps:get(v_a, S49), (maps:get(v_i, S49))+1) + atomics:get(maps:get(v_pre, S49), (maps:get(v_lo, S49))+1)))), S49 end,
            S56 = maps:put(v_i, (maps:get(v_i, S55) + 1), S55),
            S56
        end),
        S57 = maps:put(v_i, (maps:get(v_n, S45) - 1), S45),
        S58 = run_loop(8, S57, fun(S59) -> (maps:get(v_i, S59) >= 0) end, fun(S59) ->
            S60 = maps:put(v_lo, (maps:get(v_i, S59) + 1), S59),
            S61 = maps:put(v_hi, maps:get(v_n, S60), S60),
            S62 = run_loop(9, S61, fun(S63) -> (maps:get(v_lo, S63) < maps:get(v_hi, S63)) end, fun(S63) ->
                S64 = maps:put(v_mid, ((maps:get(v_lo, S63) + maps:get(v_hi, S63)) div 2), S63),
                S65 = case (atomics:get(maps:get(v_x, S64), (maps:get(v_mid, S64))+1) < (atomics:get(maps:get(v_x, S64), (maps:get(v_i, S64))+1) + ArgGap)) of
                    true ->
                        S66 = maps:put(v_lo, (maps:get(v_mid, S64) + 1), S64),
                        S66;
                    false ->
                        S67 = maps:put(v_hi, maps:get(v_mid, S64), S64),
                        S67
                end,
                S65
            end),
            S68 = begin atomics:put(maps:get(v_suf, S62), (maps:get(v_i, S62))+1, erlang:max(atomics:get(maps:get(v_suf, S62), ((maps:get(v_i, S62) + 1))+1), (atomics:get(maps:get(v_a, S62), (maps:get(v_i, S62))+1) + atomics:get(maps:get(v_suf, S62), (maps:get(v_lo, S62))+1)))), S62 end,
            S69 = maps:put(v_i, (maps:get(v_i, S68) - 1), S68),
            S69
        end),
        S70 = maps:put(v_ans, atomics:get(maps:get(v_pre, S58), (maps:get(v_n, S58))+1), S58),
        S71 = maps:put(v_i, 0, S70),
        S72 = run_loop(10, S71, fun(S73) -> (maps:get(v_i, S73) < maps:get(v_n, S73)) end, fun(S73) ->
            S74 = maps:put(v_lo, 0, S73),
            S75 = maps:put(v_hi, maps:get(v_i, S74), S74),
            S76 = run_loop(11, S75, fun(S77) -> (maps:get(v_lo, S77) < maps:get(v_hi, S77)) end, fun(S77) ->
                S78 = maps:put(v_mid, ((maps:get(v_lo, S77) + maps:get(v_hi, S77)) div 2), S77),
                S79 = case (atomics:get(maps:get(v_x, S78), (maps:get(v_mid, S78))+1) =< (atomics:get(maps:get(v_x, S78), (maps:get(v_i, S78))+1) - (2 * ArgGap))) of
                    true ->
                        S80 = maps:put(v_lo, (maps:get(v_mid, S78) + 1), S78),
                        S80;
                    false ->
                        S81 = maps:put(v_hi, maps:get(v_mid, S78), S78),
                        S81
                end,
                S79
            end),
            S82 = maps:put(v_left, maps:get(v_lo, S76), S76),
            S83 = maps:put(v_lo, (maps:get(v_i, S82) + 1), S82),
            S84 = maps:put(v_hi, maps:get(v_n, S83), S83),
            S85 = run_loop(12, S84, fun(S86) -> (maps:get(v_lo, S86) < maps:get(v_hi, S86)) end, fun(S86) ->
                S87 = maps:put(v_mid, ((maps:get(v_lo, S86) + maps:get(v_hi, S86)) div 2), S86),
                S88 = case (atomics:get(maps:get(v_x, S87), (maps:get(v_mid, S87))+1) < (atomics:get(maps:get(v_x, S87), (maps:get(v_i, S87))+1) + (2 * ArgGap))) of
                    true ->
                        S89 = maps:put(v_lo, (maps:get(v_mid, S87) + 1), S87),
                        S89;
                    false ->
                        S90 = maps:put(v_hi, maps:get(v_mid, S87), S87),
                        S90
                end,
                S88
            end),
            S91 = maps:put(v_ans, erlang:max(maps:get(v_ans, S85), ((atomics:get(maps:get(v_pre, S85), (maps:get(v_left, S85))+1) + (atomics:get(maps:get(v_a, S85), (maps:get(v_i, S85))+1) * ArgBoost)) + atomics:get(maps:get(v_suf, S85), (maps:get(v_lo, S85))+1))), S85),
            S92 = maps:put(v_i, (maps:get(v_i, S91) + 1), S91),
            S92
        end),
        throw({done, maps:get(v_ans, S72)})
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
