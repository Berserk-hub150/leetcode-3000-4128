-spec earliest_activation_times(integer(), [[integer()]], [integer()]) -> [integer()].
earliest_activation_times(ArgN, ArgEdgesInput, ArgRequiredSignalsInput) ->
    ArgEdges = list_to_tuple([list_to_tuple(Row) || Row <- ArgEdgesInput]),
    ArgRequiredSignals = list_to_tuple(ArgRequiredSignalsInput),
    S1 = #{},
    try
        S2 = maps:put(v_m, tuple_size(ArgEdges), S1),
        S3 = maps:put(v_head, new_array(ArgN, (-1)), S2),
        S4 = maps:put(v_link, new_array(maps:get(v_m, S3), 0), S3),
        S5 = maps:put(v_i, 0, S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_i, S7) < maps:get(v_m, S7)) end, fun(S7) ->
            S8 = maps:put(v_u, element((0)+1, element((maps:get(v_i, S7))+1, ArgEdges)), S7),
            S9 = begin atomics:put(maps:get(v_link, S8), (maps:get(v_i, S8))+1, atomics:get(maps:get(v_head, S8), (maps:get(v_u, S8))+1)), S8 end,
            S10 = begin atomics:put(maps:get(v_head, S9), (maps:get(v_u, S9))+1, maps:get(v_i, S9)), S9 end,
            S11 = maps:put(v_i, (maps:get(v_i, S10) + 1), S10),
            S11
        end),
        S12 = maps:put(v_need, new_array(ArgN, 0), S6),
        S13 = maps:put(v_i, 0, S12),
        S14 = run_loop(2, S13, fun(S15) -> (maps:get(v_i, S15) < ArgN) end, fun(S15) ->
            S16 = begin atomics:put(maps:get(v_need, S15), (maps:get(v_i, S15))+1, element((maps:get(v_i, S15))+1, ArgRequiredSignals)), S15 end,
            S17 = maps:put(v_i, (maps:get(v_i, S16) + 1), S16),
            S17
        end),
        S18 = maps:put(v_out, new_array(ArgN, (-1)), S14),
        S19 = begin atomics:put(maps:get(v_out, S18), (0)+1, 0), S18 end,
        S20 = maps:put(v_ht, new_array((maps:get(v_m, S19) + 1), 0), S19),
        S21 = maps:put(v_hv, new_array((maps:get(v_m, S20) + 1), 0), S20),
        S22 = maps:put(v_top, 0, S21),
        S23 = maps:put(v_u, 0, S22),
        S24 = maps:put(v_t, 0, S23),
        S25 = run_loop(3, S24, fun(S26) -> (maps:get(v_u, S26) >= 0) end, fun(S26) ->
            S27 = maps:put(v_e, atomics:get(maps:get(v_head, S26), (maps:get(v_u, S26))+1), S26),
            S28 = run_loop(4, S27, fun(S29) -> (maps:get(v_e, S29) >= 0) end, fun(S29) ->
                S30 = maps:put(v_time, (maps:get(v_t, S29) + element((2)+1, element((maps:get(v_e, S29))+1, ArgEdges))), S29),
                S31 = maps:put(v_v, element((1)+1, element((maps:get(v_e, S30))+1, ArgEdges)), S30),
                S32 = maps:put(v_pos, maps:get(v_top, S31), S31),
                S33 = maps:put(v_top, (maps:get(v_top, S32) + 1), S32),
                S34 = run_loop(5, S33, fun(S35) -> (maps:get(v_pos, S35) > 0) end, fun(S35) ->
                    S36 = maps:put(v_par, ((maps:get(v_pos, S35) - 1) div 2), S35),
                    S37 = case (atomics:get(maps:get(v_ht, S36), (maps:get(v_par, S36))+1) =< maps:get(v_time, S36)) of
                        true ->
                            throw({loop_break, 5, S36});
                        false ->
                            S36
                    end,
                    S39 = begin atomics:put(maps:get(v_ht, S37), (maps:get(v_pos, S37))+1, atomics:get(maps:get(v_ht, S37), (maps:get(v_par, S37))+1)), S37 end,
                    S40 = begin atomics:put(maps:get(v_hv, S39), (maps:get(v_pos, S39))+1, atomics:get(maps:get(v_hv, S39), (maps:get(v_par, S39))+1)), S39 end,
                    S41 = maps:put(v_pos, maps:get(v_par, S40), S40),
                    S41
                end),
                S42 = begin atomics:put(maps:get(v_ht, S34), (maps:get(v_pos, S34))+1, maps:get(v_time, S34)), S34 end,
                S43 = begin atomics:put(maps:get(v_hv, S42), (maps:get(v_pos, S42))+1, maps:get(v_v, S42)), S42 end,
                S44 = maps:put(v_e, atomics:get(maps:get(v_link, S43), (maps:get(v_e, S43))+1), S43),
                S44
            end),
            S45 = maps:put(v_u, (-1), S28),
            S46 = run_loop(6, S45, fun(S47) -> (maps:get(v_top, S47) > 0) end, fun(S47) ->
                S48 = maps:put(v_time, atomics:get(maps:get(v_ht, S47), (0)+1), S47),
                S49 = maps:put(v_v, atomics:get(maps:get(v_hv, S48), (0)+1), S48),
                S50 = maps:put(v_top, (maps:get(v_top, S49) - 1), S49),
                S51 = maps:put(v_last, atomics:get(maps:get(v_ht, S50), (maps:get(v_top, S50))+1), S50),
                S52 = maps:put(v_lastv, atomics:get(maps:get(v_hv, S51), (maps:get(v_top, S51))+1), S51),
                S53 = maps:put(v_pos, 0, S52),
                S54 = run_loop(7, S53, fun(S55) -> (((2 * maps:get(v_pos, S55)) + 1) < maps:get(v_top, S55)) end, fun(S55) ->
                    S56 = maps:put(v_child, ((2 * maps:get(v_pos, S55)) + 1), S55),
                    S57 = case (((maps:get(v_child, S56) + 1) < maps:get(v_top, S56)) andalso (atomics:get(maps:get(v_ht, S56), ((maps:get(v_child, S56) + 1))+1) < atomics:get(maps:get(v_ht, S56), (maps:get(v_child, S56))+1))) of
                        true ->
                            S58 = maps:put(v_child, (maps:get(v_child, S56) + 1), S56),
                            S58;
                        false ->
                            S56
                    end,
                    S59 = case (atomics:get(maps:get(v_ht, S57), (maps:get(v_child, S57))+1) >= maps:get(v_last, S57)) of
                        true ->
                            throw({loop_break, 7, S57});
                        false ->
                            S57
                    end,
                    S61 = begin atomics:put(maps:get(v_ht, S59), (maps:get(v_pos, S59))+1, atomics:get(maps:get(v_ht, S59), (maps:get(v_child, S59))+1)), S59 end,
                    S62 = begin atomics:put(maps:get(v_hv, S61), (maps:get(v_pos, S61))+1, atomics:get(maps:get(v_hv, S61), (maps:get(v_child, S61))+1)), S61 end,
                    S63 = maps:put(v_pos, maps:get(v_child, S62), S62),
                    S63
                end),
                S64 = begin atomics:put(maps:get(v_ht, S54), (maps:get(v_pos, S54))+1, maps:get(v_last, S54)), S54 end,
                S65 = begin atomics:put(maps:get(v_hv, S64), (maps:get(v_pos, S64))+1, maps:get(v_lastv, S64)), S64 end,
                S66 = case (atomics:get(maps:get(v_out, S65), (maps:get(v_v, S65))+1) =:= (-1)) of
                    true ->
                        S67 = begin atomics:put(maps:get(v_need, S65), (maps:get(v_v, S65))+1, (atomics:get(maps:get(v_need, S65), (maps:get(v_v, S65))+1) - 1)), S65 end,
                        S68 = case (atomics:get(maps:get(v_need, S67), (maps:get(v_v, S67))+1) =:= 0) of
                            true ->
                                S69 = begin atomics:put(maps:get(v_out, S67), (maps:get(v_v, S67))+1, maps:get(v_time, S67)), S67 end,
                                S70 = maps:put(v_t, maps:get(v_time, S69), S69),
                                S71 = maps:put(v_u, maps:get(v_v, S70), S70),
                                throw({loop_break, 6, S71});
                            false ->
                                S67
                        end,
                        S68;
                    false ->
                        S65
                end,
                S66
            end),
            S46
        end),
        throw({done, [atomics:get(maps:get(v_out, S25), RI+1) || RI <- lists:seq(0, ArgN-1)]})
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
