-spec find_mismatched_segments(unicode:unicode_binary(), unicode:unicode_binary()) -> [[binary()]].
find_mismatched_segments(ArgS1, ArgS2) ->
    S1 = #{},
    try
        S2 = maps:put(v_n, byte_size(ArgS1), S1),
        S3 = maps:put(v_out, new_array((2 * maps:get(v_n, S2)), 0), S2),
        S4 = maps:put(v_count, 0, S3),
        S5 = maps:put(v_i, 0, S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_i, S7) < maps:get(v_n, S7)) end, fun(S7) ->
            S8 = case (binary:at(ArgS1, maps:get(v_i, S7)) =:= binary:at(ArgS2, maps:get(v_i, S7))) of
                true ->
                    S9 = maps:put(v_i, (maps:get(v_i, S7) + 1), S7),
                    S9;
                false ->
                    S10 = maps:put(v_j, (maps:get(v_i, S7) + 1), S7),
                    S11 = run_loop(2, S10, fun(S12) -> ((maps:get(v_j, S12) < maps:get(v_n, S12)) andalso (binary:at(ArgS1, maps:get(v_j, S12)) =/= binary:at(ArgS2, maps:get(v_j, S12)))) end, fun(S12) ->
                        S13 = maps:put(v_j, (maps:get(v_j, S12) + 1), S12),
                        S13
                    end),
                    S14 = begin atomics:put(maps:get(v_out, S11), ((2 * maps:get(v_count, S11)))+1, maps:get(v_i, S11)), S11 end,
                    S15 = begin atomics:put(maps:get(v_out, S14), (((2 * maps:get(v_count, S14)) + 1))+1, maps:get(v_j, S14)), S14 end,
                    S16 = maps:put(v_count, (maps:get(v_count, S15) + 1), S15),
                    S17 = maps:put(v_i, maps:get(v_j, S16), S16),
                    S17
            end,
            S8
        end),
        throw({done, [[binary:part(ArgS1,atomics:get(maps:get(v_out, S6),2*RI+1),atomics:get(maps:get(v_out, S6),2*RI+2)-atomics:get(maps:get(v_out, S6),2*RI+1)),binary:part(ArgS2,atomics:get(maps:get(v_out, S6),2*RI+1),atomics:get(maps:get(v_out, S6),2*RI+2)-atomics:get(maps:get(v_out, S6),2*RI+1))] || RI <- lists:seq(0, maps:get(v_count, S6)-1)]})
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
