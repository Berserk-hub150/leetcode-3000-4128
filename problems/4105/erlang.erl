-spec repeated_string_match(unicode:unicode_binary(), unicode:unicode_binary(), integer(), integer()) -> boolean().
repeated_string_match(ArgA, ArgB, ArgX, ArgY) ->
    S1 = #{},
    try
        S2 = maps:put(v_n, byte_size(ArgA), S1),
        S3 = maps:put(v_m, byte_size(ArgB), S2),
        S4 = maps:put(v_u, maps:get(v_n, S3), S3),
        S5 = maps:put(v_v, maps:get(v_m, S4), S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_v, S7) > 0) end, fun(S7) ->
            S8 = maps:put(v_t, (maps:get(v_u, S7) rem maps:get(v_v, S7)), S7),
            S9 = maps:put(v_u, maps:get(v_v, S8), S8),
            S10 = maps:put(v_v, maps:get(v_t, S9), S9),
            S10
        end),
        S11 = maps:put(v_length, erlang:min((maps:get(v_m, S6) * ArgY), ((maps:get(v_n, S6) + maps:get(v_m, S6)) - maps:get(v_u, S6))), S6),
        S12 = maps:put(v_count, maps:get(v_n, S11), S11),
        S13 = case (maps:get(v_length, S12) =:= ((maps:get(v_n, S12) + maps:get(v_m, S12)) - maps:get(v_u, S12))) of
            true ->
                S14 = maps:put(v_count, maps:get(v_u, S12), S12),
                S14;
            false ->
                S12
        end,
        S15 = maps:put(v_count, erlang:min(maps:get(v_count, S13), (((maps:get(v_n, S13) * ArgX) - (maps:get(v_m, S13) * ArgY)) + 1)), S13),
        S16 = case (maps:get(v_count, S15) =< 0) of
            true ->
                throw({done, false});
            false ->
                S15
        end,
        S18 = case (maps:get(v_length, S16) =:= 0) of
            true ->
                throw({done, true});
            false ->
                S16
        end,
        S20 = maps:put(v_f, new_array(maps:get(v_length, S18), 0), S18),
        S21 = maps:put(v_i, 1, S20),
        S22 = maps:put(v_j, 0, S21),
        S23 = run_loop(2, S22, fun(S24) -> (maps:get(v_i, S24) < maps:get(v_length, S24)) end, fun(S24) ->
            S25 = run_loop(3, S24, fun(S26) -> ((maps:get(v_j, S26) > 0) andalso (binary:at(ArgB, (maps:get(v_i, S26) rem maps:get(v_m, S26))) =/= binary:at(ArgB, (maps:get(v_j, S26) rem maps:get(v_m, S26))))) end, fun(S26) ->
                S27 = maps:put(v_j, atomics:get(maps:get(v_f, S26), ((maps:get(v_j, S26) - 1))+1), S26),
                S27
            end),
            S28 = case (binary:at(ArgB, (maps:get(v_i, S25) rem maps:get(v_m, S25))) =:= binary:at(ArgB, (maps:get(v_j, S25) rem maps:get(v_m, S25)))) of
                true ->
                    S29 = maps:put(v_j, (maps:get(v_j, S25) + 1), S25),
                    S29;
                false ->
                    S25
            end,
            S30 = begin atomics:put(maps:get(v_f, S28), (maps:get(v_i, S28))+1, maps:get(v_j, S28)), S28 end,
            S31 = maps:put(v_i, (maps:get(v_i, S30) + 1), S30),
            S31
        end),
        S32 = maps:put(v_j, 0, S23),
        S33 = maps:put(v_i, 0, S32),
        S34 = run_loop(4, S33, fun(S35) -> (maps:get(v_i, S35) < ((maps:get(v_length, S35) + maps:get(v_count, S35)) - 1)) end, fun(S35) ->
            S36 = run_loop(5, S35, fun(S37) -> ((maps:get(v_j, S37) > 0) andalso (binary:at(ArgA, (maps:get(v_i, S37) rem maps:get(v_n, S37))) =/= binary:at(ArgB, (maps:get(v_j, S37) rem maps:get(v_m, S37))))) end, fun(S37) ->
                S38 = maps:put(v_j, atomics:get(maps:get(v_f, S37), ((maps:get(v_j, S37) - 1))+1), S37),
                S38
            end),
            S39 = case (binary:at(ArgA, (maps:get(v_i, S36) rem maps:get(v_n, S36))) =:= binary:at(ArgB, (maps:get(v_j, S36) rem maps:get(v_m, S36)))) of
                true ->
                    S40 = maps:put(v_j, (maps:get(v_j, S36) + 1), S36),
                    S40;
                false ->
                    S36
            end,
            S41 = case (maps:get(v_j, S39) =:= maps:get(v_length, S39)) of
                true ->
                    throw({done, true});
                false ->
                    S39
            end,
            S43 = maps:put(v_i, (maps:get(v_i, S41) + 1), S41),
            S43
        end),
        throw({done, false})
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
