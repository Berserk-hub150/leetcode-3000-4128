defmodule Solution do
  import Bitwise
  @spec min_cost([integer]) :: integer
  def min_cost(arg_numsInput) do
    arg_nums = List.to_tuple(arg_numsInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = Map.put(s2, :v_ans, 9000000000000000)
      s4 = Map.put(s3, :v_l, 0)
      s5 = Map.put(s4, :v_r, 0)
      s6 = run_loop(1, s5, fn s7 -> (s7.v_r < s7.v_n) end, fn s7 ->
          s8 = Map.put(s7, :v_x, elem(arg_nums, s7.v_r))
          s9 = if ((s8.v_r == (s8.v_n - 1)) or (s8.v_x != elem(arg_nums, (s8.v_r + 1)))) do
              s10 = if ((s8.v_r > 0) and (s8.v_l < (s8.v_n - 1))) do
                  s11 = Map.put(s8, :v_ans, min(s8.v_ans, ((((s8.v_l + s8.v_n) - s8.v_r) - 1) * s8.v_x)))
                  s11
              else
                  s8
              end
              s12 = Map.put(s10, :v_l, (s10.v_r + 1))
              s12
          else
              s8
          end
          s13 = Map.put(s9, :v_r, (s9.v_r + 1))
          s13
      end)
      throw({:done, s6.v_ans})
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
