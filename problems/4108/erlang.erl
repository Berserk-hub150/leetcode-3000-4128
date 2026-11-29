-spec min_cost(integer(), unicode:unicode_binary(), [[integer()]]) -> integer().
min_cost(ArgN, ArgColors, ArgEdgesInput) ->
    ArgEdges = list_to_tuple([list_to_tuple(Row) || Row <- ArgEdgesInput]),
    S1 = #{},
    try
        S2 = maps:put(v_head, new_array(ArgN, (-1)), S1),
        S3 = maps:put(v_to, new_array((2 * tuple_size(ArgEdges)), 0), S2),
        S4 = maps:put(v_link, new_array((2 * tuple_size(ArgEdges)), 0), S3),
        S5 = maps:put(v_i, 0, S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_i, S7) < tuple_size(ArgEdges)) end, fun(S7) ->
            S8 = maps:put(v_u, element((0)+1, element((maps:get(v_i, S7))+1, ArgEdges)), S7),
            S9 = maps:put(v_v, element((1)+1, element((maps:get(v_i, S8))+1, ArgEdges)), S8),
            S10 = begin atomics:put(maps:get(v_to, S9), ((2 * maps:get(v_i, S9)))+1, maps:get(v_v, S9)), S9 end,
            S11 = begin atomics:put(maps:get(v_link, S10), ((2 * maps:get(v_i, S10)))+1, atomics:get(maps:get(v_head, S10), (maps:get(v_u, S10))+1)), S10 end,
            S12 = begin atomics:put(maps:get(v_head, S11), (maps:get(v_u, S11))+1, (2 * maps:get(v_i, S11))), S11 end,
            S13 = begin atomics:put(maps:get(v_to, S12), (((2 * maps:get(v_i, S12)) + 1))+1, maps:get(v_u, S12)), S12 end,
            S14 = begin atomics:put(maps:get(v_link, S13), (((2 * maps:get(v_i, S13)) + 1))+1, atomics:get(maps:get(v_head, S13), (maps:get(v_v, S13))+1)), S13 end,
            S15 = begin atomics:put(maps:get(v_head, S14), (maps:get(v_v, S14))+1, ((2 * maps:get(v_i, S14)) + 1)), S14 end,
            S16 = maps:put(v_i, (maps:get(v_i, S15) + 1), S15),
            S16
        end),
        S17 = maps:put(v_parent, new_array(ArgN, (-2)), S6),
        S18 = maps:put(v_order, new_array(ArgN, 0), S17),
        S19 = begin atomics:put(maps:get(v_parent, S18), (0)+1, (-1)), S18 end,
        S20 = maps:put(v_end, 1, S19),
        S21 = maps:put(v_i, 0, S20),
        S22 = run_loop(2, S21, fun(S23) -> (maps:get(v_i, S23) < maps:get(v_end, S23)) end, fun(S23) ->
            S24 = maps:put(v_u, atomics:get(maps:get(v_order, S23), (maps:get(v_i, S23))+1), S23),
            S25 = maps:put(v_e, atomics:get(maps:get(v_head, S24), (maps:get(v_u, S24))+1), S24),
            S26 = run_loop(3, S25, fun(S27) -> (maps:get(v_e, S27) >= 0) end, fun(S27) ->
                S28 = maps:put(v_v, atomics:get(maps:get(v_to, S27), (maps:get(v_e, S27))+1), S27),
                S29 = case (atomics:get(maps:get(v_parent, S28), (maps:get(v_v, S28))+1) =:= (-2)) of
                    true ->
                        S30 = begin atomics:put(maps:get(v_parent, S28), (maps:get(v_v, S28))+1, maps:get(v_u, S28)), S28 end,
                        S31 = begin atomics:put(maps:get(v_order, S30), (maps:get(v_end, S30))+1, maps:get(v_v, S30)), S30 end,
                        S32 = maps:put(v_end, (maps:get(v_end, S31) + 1), S31),
                        S32;
                    false ->
                        S28
                end,
                S33 = maps:put(v_e, atomics:get(maps:get(v_link, S29), (maps:get(v_e, S29))+1), S29),
                S33
            end),
            S34 = maps:put(v_i, (maps:get(v_i, S26) + 1), S26),
            S34
        end),
        S35 = maps:put(v_size, new_array(ArgN, 1), S22),
        S36 = maps:put(v_dp, new_array(ArgN, 0), S35),
        S37 = maps:put(v_total, 0, S36),
        S38 = maps:put(v_mn, 0, S37),
        S39 = maps:put(v_i, (ArgN - 1), S38),
        S40 = run_loop(4, S39, fun(S41) -> (maps:get(v_i, S41) >= 0) end, fun(S41) ->
            S42 = maps:put(v_u, atomics:get(maps:get(v_order, S41), (maps:get(v_i, S41))+1), S41),
            S43 = maps:put(v_e, atomics:get(maps:get(v_head, S42), (maps:get(v_u, S42))+1), S42),
            S44 = run_loop(5, S43, fun(S45) -> (maps:get(v_e, S45) >= 0) end, fun(S45) ->
                S46 = maps:put(v_v, atomics:get(maps:get(v_to, S45), (maps:get(v_e, S45))+1), S45),
                S47 = case (atomics:get(maps:get(v_parent, S46), (maps:get(v_v, S46))+1) =:= maps:get(v_u, S46)) of
                    true ->
                        S48 = begin atomics:put(maps:get(v_size, S46), (maps:get(v_u, S46))+1, (atomics:get(maps:get(v_size, S46), (maps:get(v_u, S46))+1) + atomics:get(maps:get(v_size, S46), (maps:get(v_v, S46))+1))), S46 end,
                        S49 = begin atomics:put(maps:get(v_dp, S48), (maps:get(v_u, S48))+1, (atomics:get(maps:get(v_dp, S48), (maps:get(v_u, S48))+1) + erlang:min(0, atomics:get(maps:get(v_dp, S48), (maps:get(v_v, S48))+1)))), S48 end,
                        S49;
                    false ->
                        S46
                end,
                S50 = maps:put(v_e, atomics:get(maps:get(v_link, S47), (maps:get(v_e, S47))+1), S47),
                S50
            end),
            S51 = case (binary:at(ArgColors, maps:get(v_u, S44)) =:= 82) of
                true ->
                    S52 = maps:put(v_total, (maps:get(v_total, S44) + atomics:get(maps:get(v_size, S44), (maps:get(v_u, S44))+1)), S44),
                    S53 = begin atomics:put(maps:get(v_dp, S52), (maps:get(v_u, S52))+1, (atomics:get(maps:get(v_dp, S52), (maps:get(v_u, S52))+1) - atomics:get(maps:get(v_size, S52), (maps:get(v_u, S52))+1))), S52 end,
                    S53;
                false ->
                    S54 = begin atomics:put(maps:get(v_dp, S44), (maps:get(v_u, S44))+1, (atomics:get(maps:get(v_dp, S44), (maps:get(v_u, S44))+1) + atomics:get(maps:get(v_size, S44), (maps:get(v_u, S44))+1))), S44 end,
                    S54
            end,
            S55 = maps:put(v_mn, erlang:min(maps:get(v_mn, S51), atomics:get(maps:get(v_dp, S51), (maps:get(v_u, S51))+1)), S51),
            S56 = maps:put(v_i, (maps:get(v_i, S55) - 1), S55),
            S56
        end),
        throw({done, (maps:get(v_total, S40) + maps:get(v_mn, S40))})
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
