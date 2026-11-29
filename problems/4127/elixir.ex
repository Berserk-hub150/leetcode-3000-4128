defmodule Solution do
  import Bitwise
  @spec max_revenue([integer], [integer], integer, integer) :: integer
  def max_revenue(arg_positionsInput, arg_revenueInput, arg_gap, arg_boost) do
    arg_positions = List.to_tuple(arg_positionsInput)
    arg_revenue = List.to_tuple(arg_revenueInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_positions))
      s3 = Map.put(s2, :v_x, new_array(s2.v_n, 0))
      s4 = Map.put(s3, :v_a, new_array(s3.v_n, 0))
      s5 = Map.put(s4, :v_i, 0)
      s6 = run_loop(1, s5, fn s7 -> (s7.v_i < s7.v_n) end, fn s7 ->
          s8 = (:atomics.put(s7.v_x, (s7.v_i)+1, elem(arg_positions, s7.v_i)); s7)
          s9 = (:atomics.put(s8.v_a, (s8.v_i)+1, elem(arg_revenue, s8.v_i)); s8)
          s10 = Map.put(s9, :v_i, (s9.v_i + 1))
          s10
      end)
      s11 = Map.put(s6, :v_sx, new_array(s6.v_n, 0))
      s12 = Map.put(s11, :v_sa, new_array(s11.v_n, 0))
      s13 = Map.put(s12, :v_width, 1)
      s14 = run_loop(2, s13, fn s15 -> (s15.v_width < s15.v_n) end, fn s15 ->
          s16 = Map.put(s15, :v_base, 0)
          s17 = run_loop(3, s16, fn s18 -> (s18.v_base < s18.v_n) end, fn s18 ->
              s19 = Map.put(s18, :v_mid, min(s18.v_n, (s18.v_base + s18.v_width)))
              s20 = Map.put(s19, :v_end, min(s19.v_n, (s19.v_base + (2 * s19.v_width))))
              s21 = Map.put(s20, :v_i, s20.v_base)
              s22 = Map.put(s21, :v_j, s21.v_mid)
              s23 = Map.put(s22, :v_k, s22.v_base)
              s24 = run_loop(4, s23, fn s25 -> (s25.v_k < s25.v_end) end, fn s25 ->
                  s26 = if ((s25.v_j >= s25.v_end) or ((s25.v_i < s25.v_mid) and (:atomics.get(s25.v_x, (s25.v_i)+1) <= :atomics.get(s25.v_x, (s25.v_j)+1)))) do
                      s27 = (:atomics.put(s25.v_sx, (s25.v_k)+1, :atomics.get(s25.v_x, (s25.v_i)+1)); s25)
                      s28 = (:atomics.put(s27.v_sa, (s27.v_k)+1, :atomics.get(s27.v_a, (s27.v_i)+1)); s27)
                      s29 = Map.put(s28, :v_i, (s28.v_i + 1))
                      s29
                  else
                      s30 = (:atomics.put(s25.v_sx, (s25.v_k)+1, :atomics.get(s25.v_x, (s25.v_j)+1)); s25)
                      s31 = (:atomics.put(s30.v_sa, (s30.v_k)+1, :atomics.get(s30.v_a, (s30.v_j)+1)); s30)
                      s32 = Map.put(s31, :v_j, (s31.v_j + 1))
                      s32
                  end
                  s33 = Map.put(s26, :v_k, (s26.v_k + 1))
                  s33
              end)
              s34 = Map.put(s24, :v_base, (s24.v_base + (2 * s24.v_width)))
              s34
          end)
          s35 = Map.put(s17, :v_i, 0)
          s36 = run_loop(5, s35, fn s37 -> (s37.v_i < s37.v_n) end, fn s37 ->
              s38 = (:atomics.put(s37.v_x, (s37.v_i)+1, :atomics.get(s37.v_sx, (s37.v_i)+1)); s37)
              s39 = (:atomics.put(s38.v_a, (s38.v_i)+1, :atomics.get(s38.v_sa, (s38.v_i)+1)); s38)
              s40 = Map.put(s39, :v_i, (s39.v_i + 1))
              s40
          end)
          s41 = Map.put(s36, :v_width, (s36.v_width * 2))
          s41
      end)
      s42 = Map.put(s14, :v_pre, new_array((s14.v_n + 1), 0))
      s43 = Map.put(s42, :v_suf, new_array((s42.v_n + 1), 0))
      s44 = Map.put(s43, :v_i, 0)
      s45 = run_loop(6, s44, fn s46 -> (s46.v_i < s46.v_n) end, fn s46 ->
          s47 = Map.put(s46, :v_lo, 0)
          s48 = Map.put(s47, :v_hi, s47.v_i)
          s49 = run_loop(7, s48, fn s50 -> (s50.v_lo < s50.v_hi) end, fn s50 ->
              s51 = Map.put(s50, :v_mid, div((s50.v_lo + s50.v_hi), 2))
              s52 = if (:atomics.get(s51.v_x, (s51.v_mid)+1) <= (:atomics.get(s51.v_x, (s51.v_i)+1) - arg_gap)) do
                  s53 = Map.put(s51, :v_lo, (s51.v_mid + 1))
                  s53
              else
                  s54 = Map.put(s51, :v_hi, s51.v_mid)
                  s54
              end
              s52
          end)
          s55 = (:atomics.put(s49.v_pre, ((s49.v_i + 1))+1, max(:atomics.get(s49.v_pre, (s49.v_i)+1), (:atomics.get(s49.v_a, (s49.v_i)+1) + :atomics.get(s49.v_pre, (s49.v_lo)+1)))); s49)
          s56 = Map.put(s55, :v_i, (s55.v_i + 1))
          s56
      end)
      s57 = Map.put(s45, :v_i, (s45.v_n - 1))
      s58 = run_loop(8, s57, fn s59 -> (s59.v_i >= 0) end, fn s59 ->
          s60 = Map.put(s59, :v_lo, (s59.v_i + 1))
          s61 = Map.put(s60, :v_hi, s60.v_n)
          s62 = run_loop(9, s61, fn s63 -> (s63.v_lo < s63.v_hi) end, fn s63 ->
              s64 = Map.put(s63, :v_mid, div((s63.v_lo + s63.v_hi), 2))
              s65 = if (:atomics.get(s64.v_x, (s64.v_mid)+1) < (:atomics.get(s64.v_x, (s64.v_i)+1) + arg_gap)) do
                  s66 = Map.put(s64, :v_lo, (s64.v_mid + 1))
                  s66
              else
                  s67 = Map.put(s64, :v_hi, s64.v_mid)
                  s67
              end
              s65
          end)
          s68 = (:atomics.put(s62.v_suf, (s62.v_i)+1, max(:atomics.get(s62.v_suf, ((s62.v_i + 1))+1), (:atomics.get(s62.v_a, (s62.v_i)+1) + :atomics.get(s62.v_suf, (s62.v_lo)+1)))); s62)
          s69 = Map.put(s68, :v_i, (s68.v_i - 1))
          s69
      end)
      s70 = Map.put(s58, :v_ans, :atomics.get(s58.v_pre, (s58.v_n)+1))
      s71 = Map.put(s70, :v_i, 0)
      s72 = run_loop(10, s71, fn s73 -> (s73.v_i < s73.v_n) end, fn s73 ->
          s74 = Map.put(s73, :v_lo, 0)
          s75 = Map.put(s74, :v_hi, s74.v_i)
          s76 = run_loop(11, s75, fn s77 -> (s77.v_lo < s77.v_hi) end, fn s77 ->
              s78 = Map.put(s77, :v_mid, div((s77.v_lo + s77.v_hi), 2))
              s79 = if (:atomics.get(s78.v_x, (s78.v_mid)+1) <= (:atomics.get(s78.v_x, (s78.v_i)+1) - (2 * arg_gap))) do
                  s80 = Map.put(s78, :v_lo, (s78.v_mid + 1))
                  s80
              else
                  s81 = Map.put(s78, :v_hi, s78.v_mid)
                  s81
              end
              s79
          end)
          s82 = Map.put(s76, :v_left, s76.v_lo)
          s83 = Map.put(s82, :v_lo, (s82.v_i + 1))
          s84 = Map.put(s83, :v_hi, s83.v_n)
          s85 = run_loop(12, s84, fn s86 -> (s86.v_lo < s86.v_hi) end, fn s86 ->
              s87 = Map.put(s86, :v_mid, div((s86.v_lo + s86.v_hi), 2))
              s88 = if (:atomics.get(s87.v_x, (s87.v_mid)+1) < (:atomics.get(s87.v_x, (s87.v_i)+1) + (2 * arg_gap))) do
                  s89 = Map.put(s87, :v_lo, (s87.v_mid + 1))
                  s89
              else
                  s90 = Map.put(s87, :v_hi, s87.v_mid)
                  s90
              end
              s88
          end)
          s91 = Map.put(s85, :v_ans, max(s85.v_ans, ((:atomics.get(s85.v_pre, (s85.v_left)+1) + (:atomics.get(s85.v_a, (s85.v_i)+1) * arg_boost)) + :atomics.get(s85.v_suf, (s85.v_lo)+1))))
          s92 = Map.put(s91, :v_i, (s91.v_i + 1))
          s92
      end)
      throw({:done, s72.v_ans})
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
