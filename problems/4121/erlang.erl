-spec min_cost([integer()]) -> integer().
min_cost(ArgNumsInput) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = maps:put(v_ans, 9000000000000000, S2),
        S4 = maps:put(v_l, 0, S3),
        S5 = maps:put(v_r, 0, S4),
        S6 = run_loop(1, S5, fun(S7) -> (maps:get(v_r, S7) < maps:get(v_n, S7)) end, fun(S7) ->
            S8 = maps:put(v_x, element((maps:get(v_r, S7))+1, ArgNums), S7),
            S9 = case ((maps:get(v_r, S8) =:= (maps:get(v_n, S8) - 1)) orelse (maps:get(v_x, S8) =/= element(((maps:get(v_r, S8) + 1))+1, ArgNums))) of
                true ->
                    S10 = case ((maps:get(v_r, S8) > 0) andalso (maps:get(v_l, S8) < (maps:get(v_n, S8) - 1))) of
                        true ->
                            S11 = maps:put(v_ans, erlang:min(maps:get(v_ans, S8), ((((maps:get(v_l, S8) + maps:get(v_n, S8)) - maps:get(v_r, S8)) - 1) * maps:get(v_x, S8))), S8),
                            S11;
                        false ->
                            S8
                    end,
                    S12 = maps:put(v_l, (maps:get(v_r, S10) + 1), S10),
                    S12;
                false ->
                    S8
            end,
            S13 = maps:put(v_r, (maps:get(v_r, S9) + 1), S9),
            S13
        end),
        throw({done, maps:get(v_ans, S6)})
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
