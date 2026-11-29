defmodule Solution do
  import Bitwise
  @spec count_consistent([integer]) :: integer
  def count_consistent(arg_numsInput) do
    arg_nums = List.to_tuple(arg_numsInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = Map.put(s2, :v_ans, 0)
      s4 = Map.put(s3, :v_i, 0)
      s5 = run_loop(1, s4, fn s6 -> (s6.v_i < s6.v_n) end, fn s6 ->
          s7 = Map.put(s6, :v_a, elem(arg_nums, s6.v_i))
          s8 = Map.put(s7, :v_b, s7.v_a)
          s9 = Map.put(s8, :v_j, s8.v_i)
          s10 = run_loop(2, s9, fn s11 -> (s11.v_j < s11.v_n) end, fn s11 ->
              s12 = Map.put(s11, :v_a, (s11.v_a &&& elem(arg_nums, s11.v_j)))
              s13 = Map.put(s12, :v_b, min(s12.v_b, elem(arg_nums, s12.v_j)))
              s14 = if (s13.v_a == s13.v_b) do
                  s15 = Map.put(s13, :v_ans, (s13.v_ans + 1))
                  s15
              else
                  s13
              end
              s16 = Map.put(s14, :v_j, (s14.v_j + 1))
              s16
          end)
          s17 = Map.put(s10, :v_i, (s10.v_i + 1))
          s17
      end)
      throw({:done, s5.v_ans})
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
