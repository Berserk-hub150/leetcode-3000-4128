defmodule Solution do
  import Bitwise
  @spec count_suffix([integer], [integer]) :: [integer]
  def count_suffix(arg_numsInput, arg_targetInput) do
    arg_nums = List.to_tuple(arg_numsInput)
    arg_target = List.to_tuple(arg_targetInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = Map.put(s2, :v_m, tuple_size(arg_target))
      s4 = Map.put(s3, :v_size, ((s3.v_n + s3.v_m) + 1))
      s5 = Map.put(s4, :v_seq, new_array(s4.v_size, 0))
      s6 = Map.put(s5, :v_keys, new_array((s5.v_n + s5.v_m), 0))
      s7 = Map.put(s6, :v_i, 0)
      s8 = run_loop(1, s7, fn s9 -> (s9.v_i < s9.v_n) end, fn s9 ->
          s10 = (:atomics.put(s9.v_seq, (s9.v_i)+1, elem(arg_nums, s9.v_i)); s9)
          s11 = (:atomics.put(s10.v_keys, (s10.v_i)+1, elem(arg_nums, s10.v_i)); s10)
          s12 = Map.put(s11, :v_i, (s11.v_i + 1))
          s12
      end)
      s13 = (:atomics.put(s8.v_seq, (s8.v_n)+1, (-9000000000000000)); s8)
      s14 = Map.put(s13, :v_i, 0)
      s15 = run_loop(2, s14, fn s16 -> (s16.v_i < s16.v_m) end, fn s16 ->
          s17 = (:atomics.put(s16.v_seq, (((s16.v_n + 1) + s16.v_i))+1, elem(arg_target, s16.v_i)); s16)
          s18 = (:atomics.put(s17.v_keys, ((s17.v_n + s17.v_i))+1, elem(arg_target, s17.v_i)); s17)
          s19 = Map.put(s18, :v_i, (s18.v_i + 1))
          s19
      end)
      s20 = Map.put(s15, :v_ks, (s15.v_n + s15.v_m))
      s21 = Map.put(s20, :v_scratch, new_array(s20.v_ks, 0))
      s22 = Map.put(s21, :v_zwidth, 1)
      s23 = run_loop(3, s22, fn s24 -> (s24.v_zwidth < s24.v_ks) end, fn s24 ->
          s25 = Map.put(s24, :v_zbase, 0)
          s26 = run_loop(4, s25, fn s27 -> (s27.v_zbase < s27.v_ks) end, fn s27 ->
              s28 = Map.put(s27, :v_zmid, min(s27.v_ks, (s27.v_zbase + s27.v_zwidth)))
              s29 = Map.put(s28, :v_zend, min(s28.v_ks, (s28.v_zbase + (2 * s28.v_zwidth))))
              s30 = Map.put(s29, :v_zi, s29.v_zbase)
              s31 = Map.put(s30, :v_zj, s30.v_zmid)
              s32 = Map.put(s31, :v_zk, s31.v_zbase)
              s33 = run_loop(5, s32, fn s34 -> (s34.v_zk < s34.v_zend) end, fn s34 ->
                  s35 = if ((s34.v_zj >= s34.v_zend) or ((s34.v_zi < s34.v_zmid) and (:atomics.get(s34.v_keys, (s34.v_zi)+1) <= :atomics.get(s34.v_keys, (s34.v_zj)+1)))) do
                      s36 = (:atomics.put(s34.v_scratch, (s34.v_zk)+1, :atomics.get(s34.v_keys, (s34.v_zi)+1)); s34)
                      s37 = Map.put(s36, :v_zi, (s36.v_zi + 1))
                      s37
                  else
                      s38 = (:atomics.put(s34.v_scratch, (s34.v_zk)+1, :atomics.get(s34.v_keys, (s34.v_zj)+1)); s34)
                      s39 = Map.put(s38, :v_zj, (s38.v_zj + 1))
                      s39
                  end
                  s40 = Map.put(s35, :v_zk, (s35.v_zk + 1))
                  s40
              end)
              s41 = Map.put(s33, :v_zbase, (s33.v_zbase + (2 * s33.v_zwidth)))
              s41
          end)
          s42 = Map.put(s26, :v_zi, 0)
          s43 = run_loop(6, s42, fn s44 -> (s44.v_zi < s44.v_ks) end, fn s44 ->
              s45 = (:atomics.put(s44.v_keys, (s44.v_zi)+1, :atomics.get(s44.v_scratch, (s44.v_zi)+1)); s44)
              s46 = Map.put(s45, :v_zi, (s45.v_zi + 1))
              s46
          end)
          s47 = Map.put(s43, :v_zwidth, (s43.v_zwidth * 2))
          s47
      end)
      s48 = Map.put(s23, :v_z, new_array(s23.v_size, 0))
      s49 = Map.put(s48, :v_l, 0)
      s50 = Map.put(s49, :v_r, 0)
      s51 = Map.put(s50, :v_i, 1)
      s52 = run_loop(7, s51, fn s53 -> (s53.v_i < s53.v_size) end, fn s53 ->
          s54 = if (s53.v_i <= s53.v_r) do
              s55 = (:atomics.put(s53.v_z, (s53.v_i)+1, min(((s53.v_r - s53.v_i) + 1), :atomics.get(s53.v_z, ((s53.v_i - s53.v_l))+1))); s53)
              s55
          else
              s53
          end
          s56 = run_loop(8, s54, fn s57 -> (((s57.v_i + :atomics.get(s57.v_z, (s57.v_i)+1)) < s57.v_size) and (:atomics.get(s57.v_seq, (:atomics.get(s57.v_z, (s57.v_i)+1))+1) == :atomics.get(s57.v_seq, ((s57.v_i + :atomics.get(s57.v_z, (s57.v_i)+1)))+1))) end, fn s57 ->
              s58 = (:atomics.put(s57.v_z, (s57.v_i)+1, (:atomics.get(s57.v_z, (s57.v_i)+1) + 1)); s57)
              s58
          end)
          s59 = if (((s56.v_i + :atomics.get(s56.v_z, (s56.v_i)+1)) - 1) > s56.v_r) do
              s60 = Map.put(s56, :v_l, s56.v_i)
              s61 = Map.put(s60, :v_r, ((s60.v_i + :atomics.get(s60.v_z, (s60.v_i)+1)) - 1))
              s61
          else
              s56
          end
          s62 = Map.put(s59, :v_i, (s59.v_i + 1))
          s62
      end)
      s63 = Map.put(s52, :v_freq, new_array(s52.v_ks, 0))
      s64 = Map.put(s63, :v_nonzero, 0)
      s65 = Map.put(s64, :v_i, 0)
      s66 = run_loop(9, s65, fn s67 -> (s67.v_i < s67.v_n) end, fn s67 ->
          s68 = Map.put(s67, :v_x, elem(arg_nums, s67.v_i))
          s69 = Map.put(s68, :v_qalo, 0)
          s70 = Map.put(s69, :v_qahi, s69.v_ks)
          s71 = run_loop(10, s70, fn s72 -> (s72.v_qalo < s72.v_qahi) end, fn s72 ->
              s73 = Map.put(s72, :v_qamid, div((s72.v_qalo + s72.v_qahi), 2))
              s74 = if (:atomics.get(s73.v_keys, (s73.v_qamid)+1) < s73.v_x) do
                  s75 = Map.put(s73, :v_qalo, (s73.v_qamid + 1))
                  s75
              else
                  s76 = Map.put(s73, :v_qahi, s73.v_qamid)
                  s76
              end
              s74
          end)
          s77 = Map.put(s71, :v_idx, s71.v_qalo)
          s78 = if (:atomics.get(s77.v_freq, (s77.v_idx)+1) == 0) do
              s79 = Map.put(s77, :v_nonzero, (s77.v_nonzero + 1))
              s79
          else
              s77
          end
          s80 = (:atomics.put(s78.v_freq, (s78.v_idx)+1, (:atomics.get(s78.v_freq, (s78.v_idx)+1) + 1)); s78)
          s81 = Map.put(s80, :v_i, (s80.v_i + 1))
          s81
      end)
      s82 = Map.put(s66, :v_out, new_array(max(0, ((s66.v_m - s66.v_n) + 1)), 0))
      s83 = Map.put(s82, :v_count, 0)
      s84 = Map.put(s83, :v_lo, 0)
      s85 = Map.put(s84, :v_i, 0)
      s86 = run_loop(11, s85, fn s87 -> (s87.v_i < s87.v_m) end, fn s87 ->
          s88 = Map.put(s87, :v_x, elem(arg_target, s87.v_i))
          s89 = if ((s88.v_i > 0) and (elem(arg_target, (s88.v_i - 1)) < s88.v_x)) do
              s90 = Map.put(s88, :v_lo, s88.v_i)
              s90
          else
              s88
          end
          s91 = Map.put(s89, :v_qblo, 0)
          s92 = Map.put(s91, :v_qbhi, s91.v_ks)
          s93 = run_loop(12, s92, fn s94 -> (s94.v_qblo < s94.v_qbhi) end, fn s94 ->
              s95 = Map.put(s94, :v_qbmid, div((s94.v_qblo + s94.v_qbhi), 2))
              s96 = if (:atomics.get(s95.v_keys, (s95.v_qbmid)+1) < s95.v_x) do
                  s97 = Map.put(s95, :v_qblo, (s95.v_qbmid + 1))
                  s97
              else
                  s98 = Map.put(s95, :v_qbhi, s95.v_qbmid)
                  s98
              end
              s96
          end)
          s99 = Map.put(s93, :v_idx, s93.v_qblo)
          s100 = if (:atomics.get(s99.v_freq, (s99.v_idx)+1) == 0) do
              s101 = Map.put(s99, :v_nonzero, (s99.v_nonzero + 1))
              s101
          else
              s99
          end
          s102 = (:atomics.put(s100.v_freq, (s100.v_idx)+1, (:atomics.get(s100.v_freq, (s100.v_idx)+1) - 1)); s100)
          s103 = if (:atomics.get(s102.v_freq, (s102.v_idx)+1) == 0) do
              s104 = Map.put(s102, :v_nonzero, (s102.v_nonzero - 1))
              s104
          else
              s102
          end
          s105 = Map.put(s103, :v_start, ((s103.v_i - s103.v_n) + 1))
          s106 = if (s105.v_start >= 0) do
              s107 = if (s105.v_nonzero == 0) do
                  s108 = (:atomics.put(s105.v_out, (s105.v_count)+1, max(0, ((min(:atomics.get(s105.v_z, (((s105.v_n + 1) + s105.v_start))+1), (s105.v_n - 1)) - max((s105.v_lo - s105.v_start), 0)) + 1))); s105)
                  s108
              else
                  s105
              end
              s109 = Map.put(s107, :v_count, (s107.v_count + 1))
              s110 = Map.put(s109, :v_x, elem(arg_target, s109.v_start))
              s111 = Map.put(s110, :v_qclo, 0)
              s112 = Map.put(s111, :v_qchi, s111.v_ks)
              s113 = run_loop(13, s112, fn s114 -> (s114.v_qclo < s114.v_qchi) end, fn s114 ->
                  s115 = Map.put(s114, :v_qcmid, div((s114.v_qclo + s114.v_qchi), 2))
                  s116 = if (:atomics.get(s115.v_keys, (s115.v_qcmid)+1) < s115.v_x) do
                      s117 = Map.put(s115, :v_qclo, (s115.v_qcmid + 1))
                      s117
                  else
                      s118 = Map.put(s115, :v_qchi, s115.v_qcmid)
                      s118
                  end
                  s116
              end)
              s119 = Map.put(s113, :v_idx, s113.v_qclo)
              s120 = if (:atomics.get(s119.v_freq, (s119.v_idx)+1) == 0) do
                  s121 = Map.put(s119, :v_nonzero, (s119.v_nonzero + 1))
                  s121
              else
                  s119
              end
              s122 = (:atomics.put(s120.v_freq, (s120.v_idx)+1, (:atomics.get(s120.v_freq, (s120.v_idx)+1) + 1)); s120)
              s123 = if (:atomics.get(s122.v_freq, (s122.v_idx)+1) == 0) do
                  s124 = Map.put(s122, :v_nonzero, (s122.v_nonzero - 1))
                  s124
              else
                  s122
              end
              s123
          else
              s105
          end
          s125 = Map.put(s106, :v_i, (s106.v_i + 1))
          s125
      end)
      throw({:done, (if s86.v_count == 0, do: [], else: Enum.map(0..(s86.v_count-1), fn ri -> :atomics.get(s86.v_out,ri+1) end))})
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
