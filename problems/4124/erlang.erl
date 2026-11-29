-spec min_operations([integer()]) -> integer().
min_operations(ArgNumsInput) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = case (maps:get(v_n, S2) < 3) of
            true ->
                throw({done, (-1)});
            false ->
                S2
        end,
        S5 = maps:put(v_lc, new_array(maps:get(v_n, S3), 0), S3),
        S6 = maps:put(v_lh, new_array(maps:get(v_n, S5), 0), S5),
        S7 = maps:put(v_rc, new_array(maps:get(v_n, S6), 0), S6),
        S8 = maps:put(v_rh, new_array(maps:get(v_n, S7), 0), S7),
        S9 = maps:put(v_heap, new_array(((2 * maps:get(v_n, S8)) + 2), 0), S8),
        S10 = maps:put(v_side, 0, S9),
        S11 = run_loop(1, S10, fun(S12) -> (maps:get(v_side, S12) < 2) end, fun(S12) ->
            S13 = maps:put(v_top, 0, S12),
            S14 = maps:put(v_cost, 0, S13),
            S15 = maps:put(v_i, 0, S14),
            S16 = run_loop(2, S15, fun(S17) -> (maps:get(v_i, S17) < maps:get(v_n, S17)) end, fun(S17) ->
                S18 = maps:put(v_j, maps:get(v_i, S17), S17),
                S19 = case (maps:get(v_side, S18) =:= 1) of
                    true ->
                        S20 = maps:put(v_j, ((maps:get(v_n, S18) - 1) - maps:get(v_i, S18)), S18),
                        S20;
                    false ->
                        S18
                end,
                S21 = maps:put(v_v, (element((maps:get(v_j, S19))+1, ArgNums) - maps:get(v_i, S19)), S19),
                S22 = maps:put(v_x, erlang:max(1, maps:get(v_v, S21)), S21),
                S23 = maps:put(v_cost, ((maps:get(v_cost, S22) + maps:get(v_x, S22)) - maps:get(v_v, S22)), S22),
                S24 = maps:put(v_t, 0, S23),
                S25 = run_loop(3, S24, fun(S26) -> (maps:get(v_t, S26) < 2) end, fun(S26) ->
                    S27 = maps:put(v_pos, maps:get(v_top, S26), S26),
                    S28 = maps:put(v_top, (maps:get(v_top, S27) + 1), S27),
                    S29 = run_loop(4, S28, fun(S30) -> (maps:get(v_pos, S30) > 0) end, fun(S30) ->
                        S31 = maps:put(v_par, ((maps:get(v_pos, S30) - 1) div 2), S30),
                        S32 = case (atomics:get(maps:get(v_heap, S31), (maps:get(v_par, S31))+1) >= maps:get(v_x, S31)) of
                            true ->
                                throw({loop_break, 4, S31});
                            false ->
                                S31
                        end,
                        S34 = begin atomics:put(maps:get(v_heap, S32), (maps:get(v_pos, S32))+1, atomics:get(maps:get(v_heap, S32), (maps:get(v_par, S32))+1)), S32 end,
                        S35 = maps:put(v_pos, maps:get(v_par, S34), S34),
                        S35
                    end),
                    S36 = begin atomics:put(maps:get(v_heap, S29), (maps:get(v_pos, S29))+1, maps:get(v_x, S29)), S29 end,
                    S37 = maps:put(v_t, (maps:get(v_t, S36) + 1), S36),
                    S37
                end),
                S38 = maps:put(v_cost, ((maps:get(v_cost, S25) + atomics:get(maps:get(v_heap, S25), (0)+1)) - maps:get(v_x, S25)), S25),
                S39 = maps:put(v_top, (maps:get(v_top, S38) - 1), S38),
                S40 = maps:put(v_last, atomics:get(maps:get(v_heap, S39), (maps:get(v_top, S39))+1), S39),
                S41 = maps:put(v_pos, 0, S40),
                S42 = run_loop(5, S41, fun(S43) -> (((2 * maps:get(v_pos, S43)) + 1) < maps:get(v_top, S43)) end, fun(S43) ->
                    S44 = maps:put(v_child, ((2 * maps:get(v_pos, S43)) + 1), S43),
                    S45 = case (((maps:get(v_child, S44) + 1) < maps:get(v_top, S44)) andalso (atomics:get(maps:get(v_heap, S44), ((maps:get(v_child, S44) + 1))+1) > atomics:get(maps:get(v_heap, S44), (maps:get(v_child, S44))+1))) of
                        true ->
                            S46 = maps:put(v_child, (maps:get(v_child, S44) + 1), S44),
                            S46;
                        false ->
                            S44
                    end,
                    S47 = case (atomics:get(maps:get(v_heap, S45), (maps:get(v_child, S45))+1) =< maps:get(v_last, S45)) of
                        true ->
                            throw({loop_break, 5, S45});
                        false ->
                            S45
                    end,
                    S49 = begin atomics:put(maps:get(v_heap, S47), (maps:get(v_pos, S47))+1, atomics:get(maps:get(v_heap, S47), (maps:get(v_child, S47))+1)), S47 end,
                    S50 = maps:put(v_pos, maps:get(v_child, S49), S49),
                    S50
                end),
                S51 = begin atomics:put(maps:get(v_heap, S42), (maps:get(v_pos, S42))+1, maps:get(v_last, S42)), S42 end,
                S52 = case (maps:get(v_side, S51) =:= 0) of
                    true ->
                        S53 = begin atomics:put(maps:get(v_lc, S51), (maps:get(v_j, S51))+1, maps:get(v_cost, S51)), S51 end,
                        S54 = begin atomics:put(maps:get(v_lh, S53), (maps:get(v_j, S53))+1, (atomics:get(maps:get(v_heap, S53), (0)+1) + maps:get(v_i, S53))), S53 end,
                        S54;
                    false ->
                        S55 = begin atomics:put(maps:get(v_rc, S51), (maps:get(v_j, S51))+1, maps:get(v_cost, S51)), S51 end,
                        S56 = begin atomics:put(maps:get(v_rh, S55), (maps:get(v_j, S55))+1, (atomics:get(maps:get(v_heap, S55), (0)+1) + maps:get(v_i, S55))), S55 end,
                        S56
                end,
                S57 = maps:put(v_i, (maps:get(v_i, S52) + 1), S52),
                S57
            end),
            S58 = maps:put(v_side, (maps:get(v_side, S16) + 1), S16),
            S58
        end),
        S59 = maps:put(v_ans, 9223372036854775807, S11),
        S60 = maps:put(v_i, 1, S59),
        S61 = run_loop(6, S60, fun(S62) -> ((maps:get(v_i, S62) + 1) < maps:get(v_n, S62)) end, fun(S62) ->
            S63 = maps:put(v_ans, erlang:min(maps:get(v_ans, S62), ((atomics:get(maps:get(v_lc, S62), ((maps:get(v_i, S62) - 1))+1) + atomics:get(maps:get(v_rc, S62), ((maps:get(v_i, S62) + 1))+1)) + erlang:max(0, ((erlang:max(atomics:get(maps:get(v_lh, S62), ((maps:get(v_i, S62) - 1))+1), atomics:get(maps:get(v_rh, S62), ((maps:get(v_i, S62) + 1))+1)) + 1) - element((maps:get(v_i, S62))+1, ArgNums))))), S62),
            S64 = maps:put(v_i, (maps:get(v_i, S63) + 1), S63),
            S64
        end),
        throw({done, maps:get(v_ans, S61)})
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
