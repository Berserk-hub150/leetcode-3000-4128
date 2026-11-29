defmodule Solution do
  import Bitwise
  @spec count_suffix([integer], [integer]) :: integer
  def count_suffix(arg_numsInput, arg_targetInput) do
    arg_nums = List.to_tuple(arg_numsInput)
    arg_target = List.to_tuple(arg_targetInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = Map.put(s2, :v_a, new_array(s2.v_n, 0))
      s4 = Map.put(s3, :v_b, new_array(s3.v_n, 0))
      s5 = Map.put(s4, :v_i, 0)
      s6 = run_loop(1, s5, fn s7 -> (s7.v_i < s7.v_n) end, fn s7 ->
          s8 = (:atomics.put(s7.v_a, (s7.v_i)+1, elem(arg_nums, s7.v_i)); s7)
          s9 = (:atomics.put(s8.v_b, (s8.v_i)+1, elem(arg_target, s8.v_i)); s8)
          s10 = Map.put(s9, :v_i, (s9.v_i + 1))
          s10
      end)
      s11 = Map.put(s6, :v_scratchA, new_array(s6.v_n, 0))
      s12 = Map.put(s11, :v_zawidth, 1)
      s13 = run_loop(2, s12, fn s14 -> (s14.v_zawidth < s14.v_n) end, fn s14 ->
          s15 = Map.put(s14, :v_zabase, 0)
          s16 = run_loop(3, s15, fn s17 -> (s17.v_zabase < s17.v_n) end, fn s17 ->
              s18 = Map.put(s17, :v_zamid, min(s17.v_n, (s17.v_zabase + s17.v_zawidth)))
              s19 = Map.put(s18, :v_zaend, min(s18.v_n, (s18.v_zabase + (2 * s18.v_zawidth))))
              s20 = Map.put(s19, :v_zai, s19.v_zabase)
              s21 = Map.put(s20, :v_zaj, s20.v_zamid)
              s22 = Map.put(s21, :v_zak, s21.v_zabase)
              s23 = run_loop(4, s22, fn s24 -> (s24.v_zak < s24.v_zaend) end, fn s24 ->
                  s25 = if ((s24.v_zaj >= s24.v_zaend) or ((s24.v_zai < s24.v_zamid) and (:atomics.get(s24.v_a, (s24.v_zai)+1) <= :atomics.get(s24.v_a, (s24.v_zaj)+1)))) do
                      s26 = (:atomics.put(s24.v_scratchA, (s24.v_zak)+1, :atomics.get(s24.v_a, (s24.v_zai)+1)); s24)
                      s27 = Map.put(s26, :v_zai, (s26.v_zai + 1))
                      s27
                  else
                      s28 = (:atomics.put(s24.v_scratchA, (s24.v_zak)+1, :atomics.get(s24.v_a, (s24.v_zaj)+1)); s24)
                      s29 = Map.put(s28, :v_zaj, (s28.v_zaj + 1))
                      s29
                  end
                  s30 = Map.put(s25, :v_zak, (s25.v_zak + 1))
                  s30
              end)
              s31 = Map.put(s23, :v_zabase, (s23.v_zabase + (2 * s23.v_zawidth)))
              s31
          end)
          s32 = Map.put(s16, :v_zai, 0)
          s33 = run_loop(5, s32, fn s34 -> (s34.v_zai < s34.v_n) end, fn s34 ->
              s35 = (:atomics.put(s34.v_a, (s34.v_zai)+1, :atomics.get(s34.v_scratchA, (s34.v_zai)+1)); s34)
              s36 = Map.put(s35, :v_zai, (s35.v_zai + 1))
              s36
          end)
          s37 = Map.put(s33, :v_zawidth, (s33.v_zawidth * 2))
          s37
      end)
      s38 = Map.put(s13, :v_scratchB, new_array(s13.v_n, 0))
      s39 = Map.put(s38, :v_zbwidth, 1)
      s40 = run_loop(6, s39, fn s41 -> (s41.v_zbwidth < s41.v_n) end, fn s41 ->
          s42 = Map.put(s41, :v_zbbase, 0)
          s43 = run_loop(7, s42, fn s44 -> (s44.v_zbbase < s44.v_n) end, fn s44 ->
              s45 = Map.put(s44, :v_zbmid, min(s44.v_n, (s44.v_zbbase + s44.v_zbwidth)))
              s46 = Map.put(s45, :v_zbend, min(s45.v_n, (s45.v_zbbase + (2 * s45.v_zbwidth))))
              s47 = Map.put(s46, :v_zbi, s46.v_zbbase)
              s48 = Map.put(s47, :v_zbj, s47.v_zbmid)
              s49 = Map.put(s48, :v_zbk, s48.v_zbbase)
              s50 = run_loop(8, s49, fn s51 -> (s51.v_zbk < s51.v_zbend) end, fn s51 ->
                  s52 = if ((s51.v_zbj >= s51.v_zbend) or ((s51.v_zbi < s51.v_zbmid) and (:atomics.get(s51.v_b, (s51.v_zbi)+1) <= :atomics.get(s51.v_b, (s51.v_zbj)+1)))) do
                      s53 = (:atomics.put(s51.v_scratchB, (s51.v_zbk)+1, :atomics.get(s51.v_b, (s51.v_zbi)+1)); s51)
                      s54 = Map.put(s53, :v_zbi, (s53.v_zbi + 1))
                      s54
                  else
                      s55 = (:atomics.put(s51.v_scratchB, (s51.v_zbk)+1, :atomics.get(s51.v_b, (s51.v_zbj)+1)); s51)
                      s56 = Map.put(s55, :v_zbj, (s55.v_zbj + 1))
                      s56
                  end
                  s57 = Map.put(s52, :v_zbk, (s52.v_zbk + 1))
                  s57
              end)
              s58 = Map.put(s50, :v_zbbase, (s50.v_zbbase + (2 * s50.v_zbwidth)))
              s58
          end)
          s59 = Map.put(s43, :v_zbi, 0)
          s60 = run_loop(9, s59, fn s61 -> (s61.v_zbi < s61.v_n) end, fn s61 ->
              s62 = (:atomics.put(s61.v_b, (s61.v_zbi)+1, :atomics.get(s61.v_scratchB, (s61.v_zbi)+1)); s61)
              s63 = Map.put(s62, :v_zbi, (s62.v_zbi + 1))
              s63
          end)
          s64 = Map.put(s60, :v_zbwidth, (s60.v_zbwidth * 2))
          s64
      end)
      s65 = Map.put(s40, :v_i, 0)
      s66 = run_loop(10, s65, fn s67 -> (s67.v_i < s67.v_n) end, fn s67 ->
          s68 = if (:atomics.get(s67.v_a, (s67.v_i)+1) != :atomics.get(s67.v_b, (s67.v_i)+1)) do
              throw({:done, 0})
          else
              s67
          end
          s70 = Map.put(s68, :v_i, (s68.v_i + 1))
          s70
      end)
      s71 = Map.put(s66, :v_hi, (s66.v_n - 1))
      s72 = Map.put(s71, :v_i, 0)
      s73 = run_loop(11, s72, fn s74 -> (s74.v_i < s74.v_n) end, fn s74 ->
          s75 = if (elem(arg_nums, s74.v_i) != elem(arg_target, s74.v_i)) do
              s76 = Map.put(s74, :v_hi, s74.v_i)
              throw({:loop_break, 11, s76})
          else
              s74
          end
          s78 = Map.put(s75, :v_i, (s75.v_i + 1))
          s78
      end)
      s79 = Map.put(s73, :v_lo, 0)
      s80 = Map.put(s79, :v_i, (s79.v_n - 1))
      s81 = run_loop(12, s80, fn s82 -> (s82.v_i > 0) end, fn s82 ->
          s83 = if (elem(arg_target, (s82.v_i - 1)) < elem(arg_target, s82.v_i)) do
              s84 = Map.put(s82, :v_lo, s82.v_i)
              throw({:loop_break, 12, s84})
          else
              s82
          end
          s86 = Map.put(s83, :v_i, (s83.v_i - 1))
          s86
      end)
      throw({:done, max(0, ((s81.v_hi - s81.v_lo) + 1))})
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
