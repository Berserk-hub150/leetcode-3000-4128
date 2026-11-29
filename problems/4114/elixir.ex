defmodule Solution do
  import Bitwise
  @spec count_consistent([integer]) :: integer
  def count_consistent(arg_numsInput) do
    arg_nums = List.to_tuple(arg_numsInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = Map.put(s2, :v_left, new_array(s2.v_n, (-1)))
      s4 = Map.put(s3, :v_st, new_array(s3.v_n, 0))
      s5 = Map.put(s4, :v_top, 0)
      s6 = Map.put(s5, :v_i, 0)
      s7 = run_loop(1, s6, fn s8 -> (s8.v_i < s8.v_n) end, fn s8 ->
          s9 = Map.put(s8, :v_x, elem(arg_nums, s8.v_i))
          s10 = run_loop(2, s9, fn s11 -> ((s11.v_top > 0) and ((elem(arg_nums, :atomics.get(s11.v_st, ((s11.v_top - 1))+1)) &&& s11.v_x) == s11.v_x)) end, fn s11 ->
              s12 = Map.put(s11, :v_top, (s11.v_top - 1))
              s12
          end)
          s13 = if (s10.v_top > 0) do
              s14 = (:atomics.put(s10.v_left, (s10.v_i)+1, :atomics.get(s10.v_st, ((s10.v_top - 1))+1)); s10)
              s14
          else
              s10
          end
          s15 = (:atomics.put(s13.v_st, (s13.v_top)+1, s13.v_i); s13)
          s16 = Map.put(s15, :v_top, (s15.v_top + 1))
          s17 = Map.put(s16, :v_i, (s16.v_i + 1))
          s17
      end)
      s18 = Map.put(s7, :v_top, 0)
      s19 = Map.put(s18, :v_ans, 0)
      s20 = Map.put(s19, :v_i, (s19.v_n - 1))
      s21 = run_loop(3, s20, fn s22 -> (s22.v_i >= 0) end, fn s22 ->
          s23 = Map.put(s22, :v_x, elem(arg_nums, s22.v_i))
          s24 = run_loop(4, s23, fn s25 -> ((s25.v_top > 0) and (elem(arg_nums, :atomics.get(s25.v_st, ((s25.v_top - 1))+1)) != s25.v_x) and ((elem(arg_nums, :atomics.get(s25.v_st, ((s25.v_top - 1))+1)) &&& s25.v_x) == s25.v_x)) end, fn s25 ->
              s26 = Map.put(s25, :v_top, (s25.v_top - 1))
              s26
          end)
          s27 = Map.put(s24, :v_right, s24.v_n)
          s28 = if (s27.v_top > 0) do
              s29 = Map.put(s27, :v_right, :atomics.get(s27.v_st, ((s27.v_top - 1))+1))
              s29
          else
              s27
          end
          s30 = Map.put(s28, :v_ans, (s28.v_ans + ((s28.v_i - :atomics.get(s28.v_left, (s28.v_i)+1)) * (s28.v_right - s28.v_i))))
          s31 = (:atomics.put(s30.v_st, (s30.v_top)+1, s30.v_i); s30)
          s32 = Map.put(s31, :v_top, (s31.v_top + 1))
          s33 = Map.put(s32, :v_i, (s32.v_i - 1))
          s33
      end)
      throw({:done, s21.v_ans})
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
