defmodule Solution do
  import Bitwise
  @spec earliest_activation_times(integer, [[integer]], [integer]) :: [integer]
  def earliest_activation_times(arg_n, arg_edgesInput, arg_required_signalsInput) do
    arg_edges = arg_edgesInput |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
    arg_required_signals = List.to_tuple(arg_required_signalsInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_m, tuple_size(arg_edges))
      s3 = Map.put(s2, :v_head, new_array(arg_n, (-1)))
      s4 = Map.put(s3, :v_link, new_array(s3.v_m, 0))
      s5 = Map.put(s4, :v_i, 0)
      s6 = run_loop(1, s5, fn s7 -> (s7.v_i < s7.v_m) end, fn s7 ->
          s8 = Map.put(s7, :v_u, elem(elem(arg_edges, s7.v_i), 0))
          s9 = (:atomics.put(s8.v_link, (s8.v_i)+1, :atomics.get(s8.v_head, (s8.v_u)+1)); s8)
          s10 = (:atomics.put(s9.v_head, (s9.v_u)+1, s9.v_i); s9)
          s11 = Map.put(s10, :v_i, (s10.v_i + 1))
          s11
      end)
      s12 = Map.put(s6, :v_need, new_array(arg_n, 0))
      s13 = Map.put(s12, :v_i, 0)
      s14 = run_loop(2, s13, fn s15 -> (s15.v_i < arg_n) end, fn s15 ->
          s16 = (:atomics.put(s15.v_need, (s15.v_i)+1, elem(arg_required_signals, s15.v_i)); s15)
          s17 = Map.put(s16, :v_i, (s16.v_i + 1))
          s17
      end)
      s18 = Map.put(s14, :v_out, new_array(arg_n, (-1)))
      s19 = (:atomics.put(s18.v_out, (0)+1, 0); s18)
      s20 = Map.put(s19, :v_ht, new_array((s19.v_m + 1), 0))
      s21 = Map.put(s20, :v_hv, new_array((s20.v_m + 1), 0))
      s22 = Map.put(s21, :v_top, 0)
      s23 = Map.put(s22, :v_u, 0)
      s24 = Map.put(s23, :v_t, 0)
      s25 = run_loop(3, s24, fn s26 -> (s26.v_u >= 0) end, fn s26 ->
          s27 = Map.put(s26, :v_e, :atomics.get(s26.v_head, (s26.v_u)+1))
          s28 = run_loop(4, s27, fn s29 -> (s29.v_e >= 0) end, fn s29 ->
              s30 = Map.put(s29, :v_time, (s29.v_t + elem(elem(arg_edges, s29.v_e), 2)))
              s31 = Map.put(s30, :v_v, elem(elem(arg_edges, s30.v_e), 1))
              s32 = Map.put(s31, :v_pos, s31.v_top)
              s33 = Map.put(s32, :v_top, (s32.v_top + 1))
              s34 = run_loop(5, s33, fn s35 -> (s35.v_pos > 0) end, fn s35 ->
                  s36 = Map.put(s35, :v_par, div((s35.v_pos - 1), 2))
                  s37 = if (:atomics.get(s36.v_ht, (s36.v_par)+1) <= s36.v_time) do
                      throw({:loop_break, 5, s36})
                  else
                      s36
                  end
                  s39 = (:atomics.put(s37.v_ht, (s37.v_pos)+1, :atomics.get(s37.v_ht, (s37.v_par)+1)); s37)
                  s40 = (:atomics.put(s39.v_hv, (s39.v_pos)+1, :atomics.get(s39.v_hv, (s39.v_par)+1)); s39)
                  s41 = Map.put(s40, :v_pos, s40.v_par)
                  s41
              end)
              s42 = (:atomics.put(s34.v_ht, (s34.v_pos)+1, s34.v_time); s34)
              s43 = (:atomics.put(s42.v_hv, (s42.v_pos)+1, s42.v_v); s42)
              s44 = Map.put(s43, :v_e, :atomics.get(s43.v_link, (s43.v_e)+1))
              s44
          end)
          s45 = Map.put(s28, :v_u, (-1))
          s46 = run_loop(6, s45, fn s47 -> (s47.v_top > 0) end, fn s47 ->
              s48 = Map.put(s47, :v_time, :atomics.get(s47.v_ht, (0)+1))
              s49 = Map.put(s48, :v_v, :atomics.get(s48.v_hv, (0)+1))
              s50 = Map.put(s49, :v_top, (s49.v_top - 1))
              s51 = Map.put(s50, :v_last, :atomics.get(s50.v_ht, (s50.v_top)+1))
              s52 = Map.put(s51, :v_lastv, :atomics.get(s51.v_hv, (s51.v_top)+1))
              s53 = Map.put(s52, :v_pos, 0)
              s54 = run_loop(7, s53, fn s55 -> (((2 * s55.v_pos) + 1) < s55.v_top) end, fn s55 ->
                  s56 = Map.put(s55, :v_child, ((2 * s55.v_pos) + 1))
                  s57 = if (((s56.v_child + 1) < s56.v_top) and (:atomics.get(s56.v_ht, ((s56.v_child + 1))+1) < :atomics.get(s56.v_ht, (s56.v_child)+1))) do
                      s58 = Map.put(s56, :v_child, (s56.v_child + 1))
                      s58
                  else
                      s56
                  end
                  s59 = if (:atomics.get(s57.v_ht, (s57.v_child)+1) >= s57.v_last) do
                      throw({:loop_break, 7, s57})
                  else
                      s57
                  end
                  s61 = (:atomics.put(s59.v_ht, (s59.v_pos)+1, :atomics.get(s59.v_ht, (s59.v_child)+1)); s59)
                  s62 = (:atomics.put(s61.v_hv, (s61.v_pos)+1, :atomics.get(s61.v_hv, (s61.v_child)+1)); s61)
                  s63 = Map.put(s62, :v_pos, s62.v_child)
                  s63
              end)
              s64 = (:atomics.put(s54.v_ht, (s54.v_pos)+1, s54.v_last); s54)
              s65 = (:atomics.put(s64.v_hv, (s64.v_pos)+1, s64.v_lastv); s64)
              s66 = if (:atomics.get(s65.v_out, (s65.v_v)+1) == (-1)) do
                  s67 = (:atomics.put(s65.v_need, (s65.v_v)+1, (:atomics.get(s65.v_need, (s65.v_v)+1) - 1)); s65)
                  s68 = if (:atomics.get(s67.v_need, (s67.v_v)+1) == 0) do
                      s69 = (:atomics.put(s67.v_out, (s67.v_v)+1, s67.v_time); s67)
                      s70 = Map.put(s69, :v_t, s69.v_time)
                      s71 = Map.put(s70, :v_u, s70.v_v)
                      throw({:loop_break, 6, s71})
                  else
                      s67
                  end
                  s68
              else
                  s65
              end
              s66
          end)
          s46
      end)
      throw({:done, (if arg_n == 0, do: [], else: Enum.map(0..(arg_n-1), fn ri -> :atomics.get(s25.v_out,ri+1) end))})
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
