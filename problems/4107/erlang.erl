-spec count_suffix([integer()], [integer()]) -> integer().
count_suffix(ArgNumsInput, ArgTargetInput) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    ArgTarget = list_to_tuple(ArgTargetInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = maps:put(v_a, new_array(maps:get(v_n, S2), 0), S2),
        S4 = maps:put(v_b, new_array(maps:get(v_n, S3), 0), S3),
        S5 = maps:put(v_i, 0, S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_i, S7) < maps:get(v_n, S7)) end, fun(S7) ->
            S8 = begin atomics:put(maps:get(v_a, S7), (maps:get(v_i, S7))+1, element((maps:get(v_i, S7))+1, ArgNums)), S7 end,
            S9 = begin atomics:put(maps:get(v_b, S8), (maps:get(v_i, S8))+1, element((maps:get(v_i, S8))+1, ArgTarget)), S8 end,
            S10 = maps:put(v_i, (maps:get(v_i, S9) + 1), S9),
            S10
        end),
        S11 = maps:put(v_scratchA, new_array(maps:get(v_n, S6), 0), S6),
        S12 = maps:put(v_zawidth, 1, S11),
        S13 = run_loop(2, S12, fun(S14) -> (maps:get(v_zawidth, S14) < maps:get(v_n, S14)) end, fun(S14) ->
            S15 = maps:put(v_zabase, 0, S14),
            S16 = run_loop(3, S15, fun(S17) -> (maps:get(v_zabase, S17) < maps:get(v_n, S17)) end, fun(S17) ->
                S18 = maps:put(v_zamid, erlang:min(maps:get(v_n, S17), (maps:get(v_zabase, S17) + maps:get(v_zawidth, S17))), S17),
                S19 = maps:put(v_zaend, erlang:min(maps:get(v_n, S18), (maps:get(v_zabase, S18) + (2 * maps:get(v_zawidth, S18)))), S18),
                S20 = maps:put(v_zai, maps:get(v_zabase, S19), S19),
                S21 = maps:put(v_zaj, maps:get(v_zamid, S20), S20),
                S22 = maps:put(v_zak, maps:get(v_zabase, S21), S21),
                S23 = run_loop(4, S22, fun(S24) -> (maps:get(v_zak, S24) < maps:get(v_zaend, S24)) end, fun(S24) ->
                    S25 = case ((maps:get(v_zaj, S24) >= maps:get(v_zaend, S24)) orelse ((maps:get(v_zai, S24) < maps:get(v_zamid, S24)) andalso (atomics:get(maps:get(v_a, S24), (maps:get(v_zai, S24))+1) =< atomics:get(maps:get(v_a, S24), (maps:get(v_zaj, S24))+1)))) of
                        true ->
                            S26 = begin atomics:put(maps:get(v_scratchA, S24), (maps:get(v_zak, S24))+1, atomics:get(maps:get(v_a, S24), (maps:get(v_zai, S24))+1)), S24 end,
                            S27 = maps:put(v_zai, (maps:get(v_zai, S26) + 1), S26),
                            S27;
                        false ->
                            S28 = begin atomics:put(maps:get(v_scratchA, S24), (maps:get(v_zak, S24))+1, atomics:get(maps:get(v_a, S24), (maps:get(v_zaj, S24))+1)), S24 end,
                            S29 = maps:put(v_zaj, (maps:get(v_zaj, S28) + 1), S28),
                            S29
                    end,
                    S30 = maps:put(v_zak, (maps:get(v_zak, S25) + 1), S25),
                    S30
                end),
                S31 = maps:put(v_zabase, (maps:get(v_zabase, S23) + (2 * maps:get(v_zawidth, S23))), S23),
                S31
            end),
            S32 = maps:put(v_zai, 0, S16),
            S33 = run_loop(5, S32, fun(S34) -> (maps:get(v_zai, S34) < maps:get(v_n, S34)) end, fun(S34) ->
                S35 = begin atomics:put(maps:get(v_a, S34), (maps:get(v_zai, S34))+1, atomics:get(maps:get(v_scratchA, S34), (maps:get(v_zai, S34))+1)), S34 end,
                S36 = maps:put(v_zai, (maps:get(v_zai, S35) + 1), S35),
                S36
            end),
            S37 = maps:put(v_zawidth, (maps:get(v_zawidth, S33) * 2), S33),
            S37
        end),
        S38 = maps:put(v_scratchB, new_array(maps:get(v_n, S13), 0), S13),
        S39 = maps:put(v_zbwidth, 1, S38),
        S40 = run_loop(6, S39, fun(S41) -> (maps:get(v_zbwidth, S41) < maps:get(v_n, S41)) end, fun(S41) ->
            S42 = maps:put(v_zbbase, 0, S41),
            S43 = run_loop(7, S42, fun(S44) -> (maps:get(v_zbbase, S44) < maps:get(v_n, S44)) end, fun(S44) ->
                S45 = maps:put(v_zbmid, erlang:min(maps:get(v_n, S44), (maps:get(v_zbbase, S44) + maps:get(v_zbwidth, S44))), S44),
                S46 = maps:put(v_zbend, erlang:min(maps:get(v_n, S45), (maps:get(v_zbbase, S45) + (2 * maps:get(v_zbwidth, S45)))), S45),
                S47 = maps:put(v_zbi, maps:get(v_zbbase, S46), S46),
                S48 = maps:put(v_zbj, maps:get(v_zbmid, S47), S47),
                S49 = maps:put(v_zbk, maps:get(v_zbbase, S48), S48),
                S50 = run_loop(8, S49, fun(S51) -> (maps:get(v_zbk, S51) < maps:get(v_zbend, S51)) end, fun(S51) ->
                    S52 = case ((maps:get(v_zbj, S51) >= maps:get(v_zbend, S51)) orelse ((maps:get(v_zbi, S51) < maps:get(v_zbmid, S51)) andalso (atomics:get(maps:get(v_b, S51), (maps:get(v_zbi, S51))+1) =< atomics:get(maps:get(v_b, S51), (maps:get(v_zbj, S51))+1)))) of
                        true ->
                            S53 = begin atomics:put(maps:get(v_scratchB, S51), (maps:get(v_zbk, S51))+1, atomics:get(maps:get(v_b, S51), (maps:get(v_zbi, S51))+1)), S51 end,
                            S54 = maps:put(v_zbi, (maps:get(v_zbi, S53) + 1), S53),
                            S54;
                        false ->
                            S55 = begin atomics:put(maps:get(v_scratchB, S51), (maps:get(v_zbk, S51))+1, atomics:get(maps:get(v_b, S51), (maps:get(v_zbj, S51))+1)), S51 end,
                            S56 = maps:put(v_zbj, (maps:get(v_zbj, S55) + 1), S55),
                            S56
                    end,
                    S57 = maps:put(v_zbk, (maps:get(v_zbk, S52) + 1), S52),
                    S57
                end),
                S58 = maps:put(v_zbbase, (maps:get(v_zbbase, S50) + (2 * maps:get(v_zbwidth, S50))), S50),
                S58
            end),
            S59 = maps:put(v_zbi, 0, S43),
            S60 = run_loop(9, S59, fun(S61) -> (maps:get(v_zbi, S61) < maps:get(v_n, S61)) end, fun(S61) ->
                S62 = begin atomics:put(maps:get(v_b, S61), (maps:get(v_zbi, S61))+1, atomics:get(maps:get(v_scratchB, S61), (maps:get(v_zbi, S61))+1)), S61 end,
                S63 = maps:put(v_zbi, (maps:get(v_zbi, S62) + 1), S62),
                S63
            end),
            S64 = maps:put(v_zbwidth, (maps:get(v_zbwidth, S60) * 2), S60),
            S64
        end),
        S65 = maps:put(v_i, 0, S40),
        S66 = run_loop(10, S65, fun(S67) -> (maps:get(v_i, S67) < maps:get(v_n, S67)) end, fun(S67) ->
            S68 = case (atomics:get(maps:get(v_a, S67), (maps:get(v_i, S67))+1) =/= atomics:get(maps:get(v_b, S67), (maps:get(v_i, S67))+1)) of
                true ->
                    throw({done, 0});
                false ->
                    S67
            end,
            S70 = maps:put(v_i, (maps:get(v_i, S68) + 1), S68),
            S70
        end),
        S71 = maps:put(v_hi, (maps:get(v_n, S66) - 1), S66),
        S72 = maps:put(v_i, 0, S71),
        S73 = run_loop(11, S72, fun(S74) -> (maps:get(v_i, S74) < maps:get(v_n, S74)) end, fun(S74) ->
            S75 = case (element((maps:get(v_i, S74))+1, ArgNums) =/= element((maps:get(v_i, S74))+1, ArgTarget)) of
                true ->
                    S76 = maps:put(v_hi, maps:get(v_i, S74), S74),
                    throw({loop_break, 11, S76});
                false ->
                    S74
            end,
            S78 = maps:put(v_i, (maps:get(v_i, S75) + 1), S75),
            S78
        end),
        S79 = maps:put(v_lo, 0, S73),
        S80 = maps:put(v_i, (maps:get(v_n, S79) - 1), S79),
        S81 = run_loop(12, S80, fun(S82) -> (maps:get(v_i, S82) > 0) end, fun(S82) ->
            S83 = case (element(((maps:get(v_i, S82) - 1))+1, ArgTarget) < element((maps:get(v_i, S82))+1, ArgTarget)) of
                true ->
                    S84 = maps:put(v_lo, maps:get(v_i, S82), S82),
                    throw({loop_break, 12, S84});
                false ->
                    S82
            end,
            S86 = maps:put(v_i, (maps:get(v_i, S83) - 1), S83),
            S86
        end),
        throw({done, erlang:max(0, ((maps:get(v_hi, S81) - maps:get(v_lo, S81)) + 1))})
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
