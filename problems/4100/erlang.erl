-spec min_activation_cost([[integer()]], [integer()]) -> integer().
min_activation_cost(ArgEdgesInput, ArgValuesInput) ->
    ArgEdges = list_to_tuple([list_to_tuple(Row) || Row <- ArgEdgesInput]),
    ArgValues = list_to_tuple(ArgValuesInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgValues), S1),
        S3 = maps:put(v_p, new_array(maps:get(v_n, S2), 0), S2),
        S4 = maps:put(v_best, new_array(maps:get(v_n, S3), 9000000000000000), S3),
        S5 = maps:put(v_i, 0, S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_i, S7) < maps:get(v_n, S7)) end, fun(S7) ->
            S8 = maps:put(v_x, element((maps:get(v_i, S7))+1, ArgValues), S7),
            S9 = maps:put(v_b, 0, S8),
            S10 = run_loop(2, S9, fun(S11) -> (maps:get(v_x, S11) > 0) end, fun(S11) ->
                S12 = maps:put(v_x, (maps:get(v_x, S11) band (maps:get(v_x, S11) - 1)), S11),
                S13 = maps:put(v_b, (1 - maps:get(v_b, S12)), S12),
                S13
            end),
            S14 = begin atomics:put(maps:get(v_p, S10), (maps:get(v_i, S10))+1, maps:get(v_b, S10)), S10 end,
            S15 = maps:put(v_i, (maps:get(v_i, S14) + 1), S14),
            S15
        end),
        S16 = maps:put(v_ans, 9000000000000000, S6),
        S17 = maps:put(v_i, 0, S16),
        S18 = run_loop(3, S17, fun(S19) -> (maps:get(v_i, S19) < tuple_size(ArgEdges)) end, fun(S19) ->
            S20 = maps:put(v_u, element((0)+1, element((maps:get(v_i, S19))+1, ArgEdges)), S19),
            S21 = maps:put(v_v, element((1)+1, element((maps:get(v_i, S20))+1, ArgEdges)), S20),
            S22 = maps:put(v_w, element((2)+1, element((maps:get(v_i, S21))+1, ArgEdges)), S21),
            S23 = case (atomics:get(maps:get(v_p, S22), (maps:get(v_u, S22))+1) =:= atomics:get(maps:get(v_p, S22), (maps:get(v_v, S22))+1)) of
                true ->
                    S24 = maps:put(v_ans, erlang:min(maps:get(v_ans, S22), maps:get(v_w, S22)), S22),
                    S24;
                false ->
                    S25 = case (atomics:get(maps:get(v_p, S22), (maps:get(v_u, S22))+1) > atomics:get(maps:get(v_p, S22), (maps:get(v_v, S22))+1)) of
                        true ->
                            S26 = maps:put(v_u, maps:get(v_v, S22), S22),
                            S26;
                        false ->
                            S22
                    end,
                    S27 = maps:put(v_ans, erlang:min(maps:get(v_ans, S25), (atomics:get(maps:get(v_best, S25), (maps:get(v_u, S25))+1) + maps:get(v_w, S25))), S25),
                    S28 = begin atomics:put(maps:get(v_best, S27), (maps:get(v_u, S27))+1, erlang:min(atomics:get(maps:get(v_best, S27), (maps:get(v_u, S27))+1), maps:get(v_w, S27))), S27 end,
                    S28
            end,
            S29 = maps:put(v_i, (maps:get(v_i, S23) + 1), S23),
            S29
        end),
        S30 = case (maps:get(v_ans, S18) =:= 9000000000000000) of
            true ->
                throw({done, (-1)});
            false ->
                S18
        end,
        throw({done, maps:get(v_ans, S30)})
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
