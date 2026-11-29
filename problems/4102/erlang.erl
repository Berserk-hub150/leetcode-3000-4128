-spec count_valid_substrings(unicode:unicode_binary()) -> integer().
count_valid_substrings(ArgS) ->
    S1 = #{},
    try
        S2 = maps:put(v_ans, 0, S1),
        S3 = maps:put(v_last, (-1), S2),
        S4 = maps:put(v_i, 0, S3),
        S5 = run_loop(1, S4, fun(S6) -> (maps:get(v_i, S6) < byte_size(ArgS)) end, fun(S6) ->
            S7 = case ((maps:get(v_i, S6) >= 2) andalso (binary:at(ArgS, (maps:get(v_i, S6) - 2)) =:= 97) andalso (binary:at(ArgS, (maps:get(v_i, S6) - 1)) =:= 98) andalso (binary:at(ArgS, maps:get(v_i, S6)) =:= 99)) of
                true ->
                    S8 = maps:put(v_last, (maps:get(v_i, S6) - 2), S6),
                    S8;
                false ->
                    S6
            end,
            S9 = maps:put(v_ans, ((maps:get(v_ans, S7) + maps:get(v_i, S7)) - maps:get(v_last, S7)), S7),
            S10 = maps:put(v_i, (maps:get(v_i, S9) + 1), S9),
            S10
        end),
        throw({done, maps:get(v_ans, S5)})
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
