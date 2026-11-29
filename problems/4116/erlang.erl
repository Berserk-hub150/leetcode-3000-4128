-spec assign_umbrella([integer()]) -> [binary()].
assign_umbrella(ArgRainInput) ->
    ArgRain = list_to_tuple(ArgRainInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgRain), S1),
        S3 = maps:put(v_out, new_array(maps:get(v_n, S2), 0), S2),
        S4 = maps:put(v_a, 0, S3),
        S5 = maps:put(v_b, 0, S4),
        S6 = maps:put(v_i, 0, S5),
        S7 = run_loop(1, S6, fun(S8) -> (maps:get(v_i, S8) < maps:get(v_n, S8)) end, fun(S8) ->
            S9 = case (element((maps:get(v_i, S8))+1, ArgRain) =:= 0) of
                true ->
                    S10 = begin atomics:put(maps:get(v_out, S8), (maps:get(v_i, S8))+1, 0), S8 end,
                    S10;
                false ->
                    S11 = case ((maps:get(v_a, S8) =< maps:get(v_b, S8)) andalso ((maps:get(v_i, S8) + 1) < maps:get(v_n, S8)) andalso (element(((maps:get(v_i, S8) + 1))+1, ArgRain) =:= 1)) of
                        true ->
                            S12 = begin atomics:put(maps:get(v_out, S8), (maps:get(v_i, S8))+1, 1), S8 end,
                            S13 = maps:put(v_a, (maps:get(v_a, S12) + 1), S12),
                            S13;
                        false ->
                            S14 = begin atomics:put(maps:get(v_out, S8), (maps:get(v_i, S8))+1, 2), S8 end,
                            S15 = maps:put(v_b, (maps:get(v_b, S14) + 1), S14),
                            S15
                    end,
                    S11
            end,
            S16 = maps:put(v_i, (maps:get(v_i, S9) + 1), S9),
            S16
        end),
        throw({done, [element(atomics:get(maps:get(v_out, S7),RI+1)+1, {<<"None">>,<<"Alice">>,<<"Bob">>}) || RI <- lists:seq(0, maps:get(v_n, S7)-1)]})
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
