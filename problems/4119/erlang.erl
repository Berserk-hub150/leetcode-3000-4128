-spec min_set_bits([integer()], integer()) -> integer().
min_set_bits(ArgNumsInput, ArgK) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    S1 = #{},
    try
        S2 = maps:put(v_bits, 1, S1),
        S3 = maps:put(v_mx, 0, S2),
        S4 = maps:put(v_i, 0, S3),
        S5 = run_loop(1, S4, fun(S6) -> (maps:get(v_i, S6) < tuple_size(ArgNums)) end, fun(S6) ->
            S7 = maps:put(v_mx, erlang:max(maps:get(v_mx, S6), element((maps:get(v_i, S6))+1, ArgNums)), S6),
            S8 = maps:put(v_i, (maps:get(v_i, S7) + 1), S7),
            S8
        end),
        S9 = run_loop(2, S5, fun(S10) -> ((1 bsl maps:get(v_bits, S10)) =< maps:get(v_mx, S10)) end, fun(S10) ->
            S11 = maps:put(v_bits, (maps:get(v_bits, S10) + 1), S10),
            S11
        end),
        S12 = maps:put(v_size, (1 bsl maps:get(v_bits, S9)), S9),
        S13 = maps:put(v_counts, new_array(maps:get(v_bits, S12), 0), S12),
        S14 = maps:put(v_bad, new_array(maps:get(v_size, S13), 0), S13),
        S15 = maps:put(v_i, 0, S14),
        S16 = run_loop(3, S15, fun(S17) -> (maps:get(v_i, S17) < tuple_size(ArgNums)) end, fun(S17) ->
            S18 = maps:put(v_x, element((maps:get(v_i, S17))+1, ArgNums), S17),
            S19 = maps:put(v_b, 0, S18),
            S20 = maps:put(v_mask, 0, S19),
            S21 = run_loop(4, S20, fun(S22) -> (maps:get(v_b, S22) < maps:get(v_bits, S22)) end, fun(S22) ->
                S23 = begin atomics:put(maps:get(v_counts, S22), (maps:get(v_b, S22))+1, (atomics:get(maps:get(v_counts, S22), (maps:get(v_b, S22))+1) + ((maps:get(v_x, S22) bsr maps:get(v_b, S22)) band 1))), S22 end,
                S24 = case (maps:get(v_i, S23) >= ArgK) of
                    true ->
                        S25 = begin atomics:put(maps:get(v_counts, S23), (maps:get(v_b, S23))+1, (atomics:get(maps:get(v_counts, S23), (maps:get(v_b, S23))+1) - ((element(((maps:get(v_i, S23) - ArgK))+1, ArgNums) bsr maps:get(v_b, S23)) band 1))), S23 end,
                        S25;
                    false ->
                        S23
                end,
                S26 = case (atomics:get(maps:get(v_counts, S24), (maps:get(v_b, S24))+1) =:= ArgK) of
                    true ->
                        S27 = maps:put(v_mask, (maps:get(v_mask, S24) bor (1 bsl maps:get(v_b, S24))), S24),
                        S27;
                    false ->
                        S24
                end,
                S28 = maps:put(v_b, (maps:get(v_b, S26) + 1), S26),
                S28
            end),
            S29 = case (maps:get(v_i, S21) >= (ArgK - 1)) of
                true ->
                    S30 = case (maps:get(v_mask, S21) =:= 0) of
                        true ->
                            throw({done, (-1)});
                        false ->
                            S21
                    end,
                    S32 = begin atomics:put(maps:get(v_bad, S30), (maps:get(v_mask, S30))+1, 1), S30 end,
                    S32;
                false ->
                    S21
            end,
            S33 = maps:put(v_i, (maps:get(v_i, S29) + 1), S29),
            S33
        end),
        S34 = maps:put(v_b, 0, S16),
        S35 = run_loop(5, S34, fun(S36) -> (maps:get(v_b, S36) < maps:get(v_bits, S36)) end, fun(S36) ->
            S37 = maps:put(v_step, (1 bsl maps:get(v_b, S36)), S36),
            S38 = maps:put(v_base, 0, S37),
            S39 = run_loop(6, S38, fun(S40) -> (maps:get(v_base, S40) < maps:get(v_size, S40)) end, fun(S40) ->
                S41 = maps:put(v_i, maps:get(v_base, S40), S40),
                S42 = run_loop(7, S41, fun(S43) -> (maps:get(v_i, S43) < (maps:get(v_base, S43) + maps:get(v_step, S43))) end, fun(S43) ->
                    S44 = begin atomics:put(maps:get(v_bad, S43), ((maps:get(v_i, S43) + maps:get(v_step, S43)))+1, (atomics:get(maps:get(v_bad, S43), ((maps:get(v_i, S43) + maps:get(v_step, S43)))+1) bor atomics:get(maps:get(v_bad, S43), (maps:get(v_i, S43))+1))), S43 end,
                    S45 = maps:put(v_i, (maps:get(v_i, S44) + 1), S44),
                    S45
                end),
                S46 = maps:put(v_base, (maps:get(v_base, S42) + (2 * maps:get(v_step, S42))), S42),
                S46
            end),
            S47 = maps:put(v_b, (maps:get(v_b, S39) + 1), S39),
            S47
        end),
        S48 = maps:put(v_ans, maps:get(v_bits, S35), S35),
        S49 = maps:put(v_y, 1, S48),
        S50 = run_loop(8, S49, fun(S51) -> (maps:get(v_y, S51) < maps:get(v_size, S51)) end, fun(S51) ->
            S52 = case (atomics:get(maps:get(v_bad, S51), (((maps:get(v_size, S51) - 1) bxor maps:get(v_y, S51)))+1) =:= 0) of
                true ->
                    S53 = maps:put(v_c, 0, S51),
                    S54 = maps:put(v_x, maps:get(v_y, S53), S53),
                    S55 = run_loop(9, S54, fun(S56) -> (maps:get(v_x, S56) > 0) end, fun(S56) ->
                        S57 = maps:put(v_x, (maps:get(v_x, S56) band (maps:get(v_x, S56) - 1)), S56),
                        S58 = maps:put(v_c, (maps:get(v_c, S57) + 1), S57),
                        S58
                    end),
                    S59 = maps:put(v_ans, erlang:min(maps:get(v_ans, S55), maps:get(v_c, S55)), S55),
                    S59;
                false ->
                    S51
            end,
            S60 = maps:put(v_y, (maps:get(v_y, S52) + 1), S52),
            S60
        end),
        throw({done, maps:get(v_ans, S50)})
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
