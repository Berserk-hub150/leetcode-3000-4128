-spec range_weighted_sum([integer()], [[integer()]]) -> [integer()].
range_weighted_sum(ArgNumsInput, ArgQueriesInput) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    ArgQueries = list_to_tuple([list_to_tuple(Row) || Row <- ArgQueriesInput]),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = maps:put(v_a, new_array(maps:get(v_n, S2), 0), S2),
        S4 = maps:put(v_s, new_array((maps:get(v_n, S3) + 1), 0), S3),
        S5 = maps:put(v_w, new_array((maps:get(v_n, S4) + 1), 0), S4),
        S6 = maps:put(v_i, 0, S5),
        S7 = run_loop(1, S6, fun(S8) -> (maps:get(v_i, S8) < maps:get(v_n, S8)) end, fun(S8) ->
            S9 = begin atomics:put(maps:get(v_a, S8), (maps:get(v_i, S8))+1, element((maps:get(v_i, S8))+1, ArgNums)), S8 end,
            S10 = maps:put(v_j, (maps:get(v_i, S9) + 1), S9),
            S11 = maps:put(v_d, atomics:get(maps:get(v_a, S10), (maps:get(v_i, S10))+1), S10),
            S12 = maps:put(v_wd, (maps:get(v_j, S11) * maps:get(v_d, S11)), S11),
            S13 = run_loop(2, S12, fun(S14) -> (maps:get(v_j, S14) =< maps:get(v_n, S14)) end, fun(S14) ->
                S15 = begin atomics:put(maps:get(v_s, S14), (maps:get(v_j, S14))+1, (atomics:get(maps:get(v_s, S14), (maps:get(v_j, S14))+1) + maps:get(v_d, S14))), S14 end,
                S16 = begin atomics:put(maps:get(v_w, S15), (maps:get(v_j, S15))+1, (atomics:get(maps:get(v_w, S15), (maps:get(v_j, S15))+1) + maps:get(v_wd, S15))), S15 end,
                S17 = maps:put(v_j, (maps:get(v_j, S16) + (maps:get(v_j, S16) band (-maps:get(v_j, S16)))), S16),
                S17
            end),
            S18 = maps:put(v_i, (maps:get(v_i, S13) + 1), S13),
            S18
        end),
        S19 = maps:put(v_out, new_array(tuple_size(ArgQueries), 0), S7),
        S20 = maps:put(v_count, 0, S19),
        S21 = maps:put(v_q, 0, S20),
        S22 = run_loop(3, S21, fun(S23) -> (maps:get(v_q, S23) < tuple_size(ArgQueries)) end, fun(S23) ->
            S24 = maps:put(v_op, element((0)+1, element((maps:get(v_q, S23))+1, ArgQueries)), S23),
            S25 = maps:put(v_l, element((1)+1, element((maps:get(v_q, S24))+1, ArgQueries)), S24),
            S26 = maps:put(v_r, element((2)+1, element((maps:get(v_q, S25))+1, ArgQueries)), S25),
            S27 = case (maps:get(v_op, S26) =:= 1) of
                true ->
                    S28 = maps:put(v_d, (maps:get(v_r, S26) - atomics:get(maps:get(v_a, S26), (maps:get(v_l, S26))+1)), S26),
                    S29 = begin atomics:put(maps:get(v_a, S28), (maps:get(v_l, S28))+1, maps:get(v_r, S28)), S28 end,
                    S30 = maps:put(v_j, (maps:get(v_l, S29) + 1), S29),
                    S31 = maps:put(v_wd, (maps:get(v_j, S30) * maps:get(v_d, S30)), S30),
                    S32 = run_loop(4, S31, fun(S33) -> (maps:get(v_j, S33) =< maps:get(v_n, S33)) end, fun(S33) ->
                        S34 = begin atomics:put(maps:get(v_s, S33), (maps:get(v_j, S33))+1, (atomics:get(maps:get(v_s, S33), (maps:get(v_j, S33))+1) + maps:get(v_d, S33))), S33 end,
                        S35 = begin atomics:put(maps:get(v_w, S34), (maps:get(v_j, S34))+1, (atomics:get(maps:get(v_w, S34), (maps:get(v_j, S34))+1) + maps:get(v_wd, S34))), S34 end,
                        S36 = maps:put(v_j, (maps:get(v_j, S35) + (maps:get(v_j, S35) band (-maps:get(v_j, S35)))), S35),
                        S36
                    end),
                    S32;
                false ->
                    S37 = maps:put(v_p, 0, S26),
                    S38 = maps:put(v_total, 0, S37),
                    S39 = maps:put(v_j, (maps:get(v_r, S38) + 1), S38),
                    S40 = run_loop(5, S39, fun(S41) -> (maps:get(v_j, S41) > 0) end, fun(S41) ->
                        S42 = maps:put(v_p, (maps:get(v_p, S41) + atomics:get(maps:get(v_s, S41), (maps:get(v_j, S41))+1)), S41),
                        S43 = maps:put(v_total, (maps:get(v_total, S42) + atomics:get(maps:get(v_w, S42), (maps:get(v_j, S42))+1)), S42),
                        S44 = maps:put(v_j, (maps:get(v_j, S43) - (maps:get(v_j, S43) band (-maps:get(v_j, S43)))), S43),
                        S44
                    end),
                    S45 = maps:put(v_j, maps:get(v_l, S40), S40),
                    S46 = run_loop(6, S45, fun(S47) -> (maps:get(v_j, S47) > 0) end, fun(S47) ->
                        S48 = maps:put(v_p, (maps:get(v_p, S47) - atomics:get(maps:get(v_s, S47), (maps:get(v_j, S47))+1)), S47),
                        S49 = maps:put(v_total, (maps:get(v_total, S48) - atomics:get(maps:get(v_w, S48), (maps:get(v_j, S48))+1)), S48),
                        S50 = maps:put(v_j, (maps:get(v_j, S49) - (maps:get(v_j, S49) band (-maps:get(v_j, S49)))), S49),
                        S50
                    end),
                    S51 = begin atomics:put(maps:get(v_out, S46), (maps:get(v_count, S46))+1, (maps:get(v_total, S46) - (maps:get(v_l, S46) * maps:get(v_p, S46)))), S46 end,
                    S52 = maps:put(v_count, (maps:get(v_count, S51) + 1), S51),
                    S52
            end,
            S53 = maps:put(v_q, (maps:get(v_q, S27) + 1), S27),
            S53
        end),
        throw({done, [atomics:get(maps:get(v_out, S22), RI+1) || RI <- lists:seq(0, maps:get(v_count, S22)-1)]})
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
