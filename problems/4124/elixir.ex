defmodule Solution do
  import Bitwise
  @spec min_operations([integer]) :: integer
  def min_operations(arg_numsInput) do
    arg_nums = List.to_tuple(arg_numsInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = if (s2.v_n < 3) do
          throw({:done, (-1)})
      else
          s2
      end
      s5 = Map.put(s3, :v_lc, new_array(s3.v_n, 0))
      s6 = Map.put(s5, :v_lh, new_array(s5.v_n, 0))
      s7 = Map.put(s6, :v_rc, new_array(s6.v_n, 0))
      s8 = Map.put(s7, :v_rh, new_array(s7.v_n, 0))
      s9 = Map.put(s8, :v_heap, new_array(((2 * s8.v_n) + 2), 0))
      s10 = Map.put(s9, :v_side, 0)
      s11 = run_loop(1, s10, fn s12 -> (s12.v_side < 2) end, fn s12 ->
          s13 = Map.put(s12, :v_top, 0)
          s14 = Map.put(s13, :v_cost, 0)
          s15 = Map.put(s14, :v_i, 0)
          s16 = run_loop(2, s15, fn s17 -> (s17.v_i < s17.v_n) end, fn s17 ->
              s18 = Map.put(s17, :v_j, s17.v_i)
              s19 = if (s18.v_side == 1) do
                  s20 = Map.put(s18, :v_j, ((s18.v_n - 1) - s18.v_i))
                  s20
              else
                  s18
              end
              s21 = Map.put(s19, :v_v, (elem(arg_nums, s19.v_j) - s19.v_i))
              s22 = Map.put(s21, :v_x, max(1, s21.v_v))
              s23 = Map.put(s22, :v_cost, ((s22.v_cost + s22.v_x) - s22.v_v))
              s24 = Map.put(s23, :v_t, 0)
              s25 = run_loop(3, s24, fn s26 -> (s26.v_t < 2) end, fn s26 ->
                  s27 = Map.put(s26, :v_pos, s26.v_top)
                  s28 = Map.put(s27, :v_top, (s27.v_top + 1))
                  s29 = run_loop(4, s28, fn s30 -> (s30.v_pos > 0) end, fn s30 ->
                      s31 = Map.put(s30, :v_par, div((s30.v_pos - 1), 2))
                      s32 = if (:atomics.get(s31.v_heap, (s31.v_par)+1) >= s31.v_x) do
                          throw({:loop_break, 4, s31})
                      else
                          s31
                      end
                      s34 = (:atomics.put(s32.v_heap, (s32.v_pos)+1, :atomics.get(s32.v_heap, (s32.v_par)+1)); s32)
                      s35 = Map.put(s34, :v_pos, s34.v_par)
                      s35
                  end)
                  s36 = (:atomics.put(s29.v_heap, (s29.v_pos)+1, s29.v_x); s29)
                  s37 = Map.put(s36, :v_t, (s36.v_t + 1))
                  s37
              end)
              s38 = Map.put(s25, :v_cost, ((s25.v_cost + :atomics.get(s25.v_heap, (0)+1)) - s25.v_x))
              s39 = Map.put(s38, :v_top, (s38.v_top - 1))
              s40 = Map.put(s39, :v_last, :atomics.get(s39.v_heap, (s39.v_top)+1))
              s41 = Map.put(s40, :v_pos, 0)
              s42 = run_loop(5, s41, fn s43 -> (((2 * s43.v_pos) + 1) < s43.v_top) end, fn s43 ->
                  s44 = Map.put(s43, :v_child, ((2 * s43.v_pos) + 1))
                  s45 = if (((s44.v_child + 1) < s44.v_top) and (:atomics.get(s44.v_heap, ((s44.v_child + 1))+1) > :atomics.get(s44.v_heap, (s44.v_child)+1))) do
                      s46 = Map.put(s44, :v_child, (s44.v_child + 1))
                      s46
                  else
                      s44
                  end
                  s47 = if (:atomics.get(s45.v_heap, (s45.v_child)+1) <= s45.v_last) do
                      throw({:loop_break, 5, s45})
                  else
                      s45
                  end
                  s49 = (:atomics.put(s47.v_heap, (s47.v_pos)+1, :atomics.get(s47.v_heap, (s47.v_child)+1)); s47)
                  s50 = Map.put(s49, :v_pos, s49.v_child)
                  s50
              end)
              s51 = (:atomics.put(s42.v_heap, (s42.v_pos)+1, s42.v_last); s42)
              s52 = if (s51.v_side == 0) do
                  s53 = (:atomics.put(s51.v_lc, (s51.v_j)+1, s51.v_cost); s51)
                  s54 = (:atomics.put(s53.v_lh, (s53.v_j)+1, (:atomics.get(s53.v_heap, (0)+1) + s53.v_i)); s53)
                  s54
              else
                  s55 = (:atomics.put(s51.v_rc, (s51.v_j)+1, s51.v_cost); s51)
                  s56 = (:atomics.put(s55.v_rh, (s55.v_j)+1, (:atomics.get(s55.v_heap, (0)+1) + s55.v_i)); s55)
                  s56
              end
              s57 = Map.put(s52, :v_i, (s52.v_i + 1))
              s57
          end)
          s58 = Map.put(s16, :v_side, (s16.v_side + 1))
          s58
      end)
      s59 = Map.put(s11, :v_ans, 9223372036854775807)
      s60 = Map.put(s59, :v_i, 1)
      s61 = run_loop(6, s60, fn s62 -> ((s62.v_i + 1) < s62.v_n) end, fn s62 ->
          s63 = Map.put(s62, :v_ans, min(s62.v_ans, ((:atomics.get(s62.v_lc, ((s62.v_i - 1))+1) + :atomics.get(s62.v_rc, ((s62.v_i + 1))+1)) + max(0, ((max(:atomics.get(s62.v_lh, ((s62.v_i - 1))+1), :atomics.get(s62.v_rh, ((s62.v_i + 1))+1)) + 1) - elem(arg_nums, s62.v_i))))))
          s64 = Map.put(s63, :v_i, (s63.v_i + 1))
          s64
      end)
      throw({:done, s61.v_ans})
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
