-spec min_cost([integer()]) -> integer().
min_cost(ArgNumsInput) ->
    ArgNums = list_to_tuple(ArgNumsInput),
    S1 = #{},
    try
        S2 = maps:put(v_n, tuple_size(ArgNums), S1),
        S3 = maps:put(v_even, 0, S2),
        S4 = maps:put(v_odd, 9000000000000000, S3),
        S5 = maps:put(v_i, 1, S4),
        S6 = run_loop(1, S5, fun(S7) -> ((maps:get(v_i, S7) + 1) < maps:get(v_n, S7)) end, fun(S7) ->
            S8 = maps:put(v_x, element((maps:get(v_i, S7))+1, ArgNums), S7),
            S9 = maps:put(v_newEven, erlang:min(maps:get(v_even, S8), (maps:get(v_odd, S8) + maps:get(v_x, S8))), S8),
            S10 = maps:put(v_odd, erlang:min(maps:get(v_odd, S9), (maps:get(v_even, S9) + maps:get(v_x, S9))), S9),
            S11 = maps:put(v_even, maps:get(v_newEven, S10), S10),
            S12 = maps:put(v_i, (maps:get(v_i, S11) + 1), S11),
            S12
        end),
        throw({done, ((element((0)+1, ArgNums) + element(((maps:get(v_n, S6) - 1))+1, ArgNums)) + maps:get(v_even, S6))})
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
