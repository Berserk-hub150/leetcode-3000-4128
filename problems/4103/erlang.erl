-spec can_remove_all([integer()], [integer()], [integer()]) -> boolean().
can_remove_all(ArgTypesInput, ArgColorsInput, ArgGroupSizeInput) ->
    ArgTypes = list_to_tuple(ArgTypesInput),
    ArgColors = list_to_tuple(ArgColorsInput),
    ArgGroupSize = list_to_tuple(ArgGroupSizeInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgTypes), S1),
        S3 = maps:put(v_st, new_array(maps:get(v_n, S2), 0), S2),
        S4 = maps:put(v_sc, new_array(maps:get(v_n, S3), 0), S3),
        S5 = maps:put(v_counts, new_array(maps:get(v_n, S4), 0), S4),
        S6 = maps:put(v_top, 0, S5),
        S7 = maps:put(v_i, 0, S6),
        S8 = run_loop(1, S7, fun(S9) -> (maps:get(v_i, S9) < maps:get(v_n, S9)) end, fun(S9) ->
            S10 = maps:put(v_t, element((maps:get(v_i, S9))+1, ArgTypes), S9),
            S11 = maps:put(v_c, element((maps:get(v_i, S10))+1, ArgColors), S10),
            S12 = case ((maps:get(v_top, S11) =:= 0) orelse (atomics:get(maps:get(v_st, S11), ((maps:get(v_top, S11) - 1))+1) =/= maps:get(v_t, S11)) orelse (atomics:get(maps:get(v_sc, S11), ((maps:get(v_top, S11) - 1))+1) =/= maps:get(v_c, S11))) of
                true ->
                    S13 = begin atomics:put(maps:get(v_st, S11), (maps:get(v_top, S11))+1, maps:get(v_t, S11)), S11 end,
                    S14 = begin atomics:put(maps:get(v_sc, S13), (maps:get(v_top, S13))+1, maps:get(v_c, S13)), S13 end,
                    S15 = begin atomics:put(maps:get(v_counts, S14), (maps:get(v_top, S14))+1, 0), S14 end,
                    S16 = maps:put(v_top, (maps:get(v_top, S15) + 1), S15),
                    S16;
                false ->
                    S11
            end,
            S17 = begin atomics:put(maps:get(v_counts, S12), ((maps:get(v_top, S12) - 1))+1, (atomics:get(maps:get(v_counts, S12), ((maps:get(v_top, S12) - 1))+1) + 1)), S12 end,
            S18 = case (atomics:get(maps:get(v_counts, S17), ((maps:get(v_top, S17) - 1))+1) =:= element((maps:get(v_t, S17))+1, ArgGroupSize)) of
                true ->
                    S19 = maps:put(v_top, (maps:get(v_top, S17) - 1), S17),
                    S19;
                false ->
                    S17
            end,
            S20 = maps:put(v_i, (maps:get(v_i, S18) + 1), S18),
            S20
        end),
        throw({done, (maps:get(v_top, S8) =:= 0)})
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
