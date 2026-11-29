-spec sum_of_good_integers(integer(), integer()) -> integer().
sum_of_good_integers(ArgN, ArgK) ->
    S1 = #{},
    try
        S2 = maps:put(v_mod, 1000000007, S1),
        S3 = maps:put(v_hi, (ArgN + ArgK), S2),
        S4 = maps:put(v_lo, (erlang:max(1, (ArgN - ArgK)) - 1), S3),
        S5 = maps:put(v_weight, 1, S4),
        S6 = run_loop(1, S5, fun(S7) -> ((maps:get(v_weight, S7) * 2) =< maps:get(v_hi, S7)) end, fun(S7) ->
            S8 = maps:put(v_weight, (maps:get(v_weight, S7) * 2), S7),
            S8
        end),
        S9 = maps:put(v_ans, 0, S6),
        S10 = maps:put(v_side, 0, S9),
        S11 = run_loop(2, S10, fun(S12) -> (maps:get(v_side, S12) < 2) end, fun(S12) ->
            S13 = maps:put(v_bound, maps:get(v_hi, S12), S12),
            S14 = case (maps:get(v_side, S13) =:= 1) of
                true ->
                    S15 = maps:put(v_bound, maps:get(v_lo, S13), S13),
                    S15;
                false ->
                    S13
            end,
            S16 = maps:put(v_ct0, 0, S14),
            S17 = maps:put(v_ct1, 1, S16),
            S18 = maps:put(v_sum0, 0, S17),
            S19 = maps:put(v_sum1, 0, S18),
            S20 = maps:put(v_w, maps:get(v_weight, S19), S19),
            S21 = run_loop(3, S20, fun(S22) -> (maps:get(v_w, S22) > 0) end, fun(S22) ->
                S23 = maps:put(v_bn, ((ArgN div maps:get(v_w, S22)) rem 2), S22),
                S24 = maps:put(v_bv, ((maps:get(v_bound, S23) div maps:get(v_w, S23)) rem 2), S23),
                S25 = maps:put(v_nct0, 0, S24),
                S26 = maps:put(v_nct1, 0, S25),
                S27 = maps:put(v_nsum0, 0, S26),
                S28 = maps:put(v_nsum1, 0, S27),
                S29 = maps:put(v_tight, 0, S28),
                S30 = run_loop(4, S29, fun(S31) -> (maps:get(v_tight, S31) < 2) end, fun(S31) ->
                    S32 = maps:put(v_cnt, maps:get(v_ct0, S31), S31),
                    S33 = maps:put(v_total, maps:get(v_sum0, S32), S32),
                    S34 = maps:put(v_up, 1, S33),
                    S35 = case (maps:get(v_tight, S34) =:= 1) of
                        true ->
                            S36 = maps:put(v_cnt, maps:get(v_ct1, S34), S34),
                            S37 = maps:put(v_total, maps:get(v_sum1, S36), S36),
                            S38 = maps:put(v_up, maps:get(v_bv, S37), S37),
                            S38;
                        false ->
                            S34
                    end,
                    S39 = maps:put(v_cur, 0, S35),
                    S40 = run_loop(5, S39, fun(S41) -> (maps:get(v_cur, S41) =< maps:get(v_up, S41)) end, fun(S41) ->
                        S42 = case ((maps:get(v_cur, S41) =:= 0) orelse (maps:get(v_bn, S41) =:= 0)) of
                            true ->
                                S43 = maps:put(v_val, ((maps:get(v_total, S41) + ((maps:get(v_cnt, S41) * ((maps:get(v_cur, S41) * maps:get(v_w, S41)) rem maps:get(v_mod, S41))) rem maps:get(v_mod, S41))) rem maps:get(v_mod, S41)), S41),
                                S44 = case ((maps:get(v_tight, S43) =:= 1) andalso (maps:get(v_cur, S43) =:= maps:get(v_up, S43))) of
                                    true ->
                                        S45 = maps:put(v_nct1, ((maps:get(v_nct1, S43) + maps:get(v_cnt, S43)) rem maps:get(v_mod, S43)), S43),
                                        S46 = maps:put(v_nsum1, ((maps:get(v_nsum1, S45) + maps:get(v_val, S45)) rem maps:get(v_mod, S45)), S45),
                                        S46;
                                    false ->
                                        S47 = maps:put(v_nct0, ((maps:get(v_nct0, S43) + maps:get(v_cnt, S43)) rem maps:get(v_mod, S43)), S43),
                                        S48 = maps:put(v_nsum0, ((maps:get(v_nsum0, S47) + maps:get(v_val, S47)) rem maps:get(v_mod, S47)), S47),
                                        S48
                                end,
                                S44;
                            false ->
                                S41
                        end,
                        S49 = maps:put(v_cur, (maps:get(v_cur, S42) + 1), S42),
                        S49
                    end),
                    S50 = maps:put(v_tight, (maps:get(v_tight, S40) + 1), S40),
                    S50
                end),
                S51 = maps:put(v_ct0, maps:get(v_nct0, S30), S30),
                S52 = maps:put(v_ct1, maps:get(v_nct1, S51), S51),
                S53 = maps:put(v_sum0, maps:get(v_nsum0, S52), S52),
                S54 = maps:put(v_sum1, maps:get(v_nsum1, S53), S53),
                S55 = maps:put(v_w, (maps:get(v_w, S54) div 2), S54),
                S55
            end),
            S56 = maps:put(v_total, ((maps:get(v_sum0, S21) + maps:get(v_sum1, S21)) rem maps:get(v_mod, S21)), S21),
            S57 = case (maps:get(v_side, S56) =:= 0) of
                true ->
                    S58 = maps:put(v_ans, maps:get(v_total, S56), S56),
                    S58;
                false ->
                    S59 = maps:put(v_ans, (((maps:get(v_ans, S56) - maps:get(v_total, S56)) + maps:get(v_mod, S56)) rem maps:get(v_mod, S56)), S56),
                    S59
            end,
            S60 = maps:put(v_side, (maps:get(v_side, S57) + 1), S57),
            S60
        end),
        throw({done, maps:get(v_ans, S11)})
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
