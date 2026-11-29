defmodule Solution do
  import Bitwise
  @spec max_difference([integer]) :: integer
  def max_difference(arg_numsInput) do
    arg_nums = List.to_tuple(arg_numsInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = Map.put(s2, :v_next1, 0)
      s4 = Map.put(s3, :v_next2, 0)
      s5 = Map.put(s4, :v_i, (s4.v_n - 1))
      s6 = run_loop(1, s5, fn s7 -> (s7.v_i >= 0) end, fn s7 ->
          s8 = Map.put(s7, :v_x, elem(arg_nums, s7.v_i))
          s9 = Map.put(s8, :v_v, (s8.v_x + s8.v_next1))
          s10 = if (rem(s9.v_x, 3) == 0) do
              s11 = Map.put(s9, :v_v, (s9.v_x - s9.v_next1))
              s11
          else
              s9
          end
          s12 = if ((s10.v_i + 1) < s10.v_n) do
              s13 = Map.put(s10, :v_s, (s10.v_x + elem(arg_nums, (s10.v_i + 1))))
              s14 = Map.put(s13, :v_t, (s13.v_s + s13.v_next2))
              s15 = if (rem(s14.v_s, 3) == 0) do
                  s16 = Map.put(s14, :v_t, (s14.v_s - s14.v_next2))
                  s16
              else
                  s14
              end
              s17 = Map.put(s15, :v_v, max(s15.v_v, s15.v_t))
              s17
          else
              s10
          end
          s18 = Map.put(s12, :v_next2, s12.v_next1)
          s19 = Map.put(s18, :v_next1, s18.v_v)
          s20 = Map.put(s19, :v_i, (s19.v_i - 1))
          s20
      end)
      throw({:done, s6.v_next1})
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
