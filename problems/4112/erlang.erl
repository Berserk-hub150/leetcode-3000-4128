-spec max_score([integer()], [integer()], [integer()]) -> integer().
max_score(ArgParentInput, ArgOpInput, ArgScoreInput) ->
    ArgParent = list_to_tuple(ArgParentInput),
    ArgOp = list_to_tuple(ArgOpInput),
    ArgScore = list_to_tuple(ArgScoreInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgParent), S1),
        S3 = maps:put(v_head, new_array(maps:get(v_n, S2), (-1)), S2),
        S4 = maps:put(v_link, new_array(maps:get(v_n, S3), (-1)), S3),
        S5 = maps:put(v_i, 1, S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_i, S7) < maps:get(v_n, S7)) end, fun(S7) ->
            S8 = maps:put(v_p, element((maps:get(v_i, S7))+1, ArgParent), S7),
            S9 = begin atomics:put(maps:get(v_link, S8), (maps:get(v_i, S8))+1, atomics:get(maps:get(v_head, S8), (maps:get(v_p, S8))+1)), S8 end,
            S10 = begin atomics:put(maps:get(v_head, S9), (maps:get(v_p, S9))+1, maps:get(v_i, S9)), S9 end,
            S11 = maps:put(v_i, (maps:get(v_i, S10) + 1), S10),
            S11
        end),
        S12 = maps:put(v_order, new_array(maps:get(v_n, S6), 0), S6),
        S13 = maps:put(v_end, 1, S12),
        S14 = maps:put(v_i, 0, S13),
        S15 = run_loop(2, S14, fun(S16) -> (maps:get(v_i, S16) < maps:get(v_end, S16)) end, fun(S16) ->
            S17 = maps:put(v_u, atomics:get(maps:get(v_order, S16), (maps:get(v_i, S16))+1), S16),
            S18 = maps:put(v_v, atomics:get(maps:get(v_head, S17), (maps:get(v_u, S17))+1), S17),
            S19 = run_loop(3, S18, fun(S20) -> (maps:get(v_v, S20) >= 0) end, fun(S20) ->
                S21 = begin atomics:put(maps:get(v_order, S20), (maps:get(v_end, S20))+1, maps:get(v_v, S20)), S20 end,
                S22 = maps:put(v_end, (maps:get(v_end, S21) + 1), S21),
                S23 = maps:put(v_v, atomics:get(maps:get(v_link, S22), (maps:get(v_v, S22))+1), S22),
                S23
            end),
            S24 = maps:put(v_i, (maps:get(v_i, S19) + 1), S19),
            S24
        end),
        S25 = maps:put(v_dp, new_array(maps:get(v_n, S15), 0), S15),
        S26 = maps:put(v_i, (maps:get(v_n, S25) - 1), S25),
        S27 = run_loop(4, S26, fun(S28) -> (maps:get(v_i, S28) >= 0) end, fun(S28) ->
            S29 = maps:put(v_u, atomics:get(maps:get(v_order, S28), (maps:get(v_i, S28))+1), S28),
            S30 = maps:put(v_tot, element((maps:get(v_u, S29))+1, ArgScore), S29),
            S31 = maps:put(v_v, atomics:get(maps:get(v_head, S30), (maps:get(v_u, S30))+1), S30),
            S32 = maps:put(v_mn, 9000000000000000, S31),
            S33 = run_loop(5, S32, fun(S34) -> (maps:get(v_v, S34) >= 0) end, fun(S34) ->
                S35 = maps:put(v_tot, (maps:get(v_tot, S34) + atomics:get(maps:get(v_dp, S34), (maps:get(v_v, S34))+1)), S34),
                S36 = maps:put(v_mn, erlang:min(maps:get(v_mn, S35), atomics:get(maps:get(v_dp, S35), (maps:get(v_v, S35))+1)), S35),
                S37 = maps:put(v_v, atomics:get(maps:get(v_link, S36), (maps:get(v_v, S36))+1), S36),
                S37
            end),
            S38 = case (atomics:get(maps:get(v_head, S33), (maps:get(v_u, S33))+1) >= 0) of
                true ->
                    S39 = case (element((maps:get(v_u, S33))+1, ArgOp) =:= 0) of
                        true ->
                            S40 = maps:put(v_mn, erlang:min(0, maps:get(v_mn, S33)), S33),
                            S40;
                        false ->
                            S33
                    end,
                    S41 = maps:put(v_tot, (maps:get(v_tot, S39) - maps:get(v_mn, S39)), S39),
                    S41;
                false ->
                    S33
            end,
            S42 = begin atomics:put(maps:get(v_dp, S38), (maps:get(v_u, S38))+1, maps:get(v_tot, S38)), S38 end,
            S43 = maps:put(v_i, (maps:get(v_i, S42) - 1), S42),
            S43
        end),
        throw({done, atomics:get(maps:get(v_dp, S27), (0)+1)})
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
