defmodule Solution do
  import Bitwise
  @spec min_cost([integer]) :: integer
  def min_cost(arg_numsInput) do
    arg_nums = List.to_tuple(arg_numsInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = Map.put(s2, :v_even, 0)
      s4 = Map.put(s3, :v_odd, 9000000000000000)
      s5 = Map.put(s4, :v_i, 1)
      s6 = run_loop(1, s5, fn s7 -> ((s7.v_i + 1) < s7.v_n) end, fn s7 ->
          s8 = Map.put(s7, :v_x, elem(arg_nums, s7.v_i))
          s9 = Map.put(s8, :v_newEven, min(s8.v_even, (s8.v_odd + s8.v_x)))
          s10 = Map.put(s9, :v_odd, min(s9.v_odd, (s9.v_even + s9.v_x)))
          s11 = Map.put(s10, :v_even, s10.v_newEven)
          s12 = Map.put(s11, :v_i, (s11.v_i + 1))
          s12
      end)
      throw({:done, ((elem(arg_nums, 0) + elem(arg_nums, (s6.v_n - 1))) + s6.v_even)})
    catch
      :throw, {:done, result} -> result
    end
  end
  defp run_loop(id, state, cond_fn, body_fn) do
    try do
      loop_step(state, cond_fn, body_fn)
    catch
      :throw, {:loop_break, ^id, final} -> final
    end
  end
  defp loop_step(state, cond_fn, body_fn) do
    if cond_fn.(state), do: loop_step(body_fn.(state), cond_fn, body_fn), else: state
  end
  defp new_array(n, v) do
    a = :atomics.new(max(1, n), signed: true)
    if n > 0, do: Enum.each(1..n, fn i -> :atomics.put(a, i, v) end)
    a
  end
end
