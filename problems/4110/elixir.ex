defmodule Solution do
  import Bitwise
  @spec maximum_length([integer], integer) :: integer
  def maximum_length(arg_numsInput, arg_k) do
    arg_nums = List.to_tuple(arg_numsInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = Map.put(s2, :v_a, new_array(s2.v_n, 0))
      s4 = Map.put(s3, :v_i, 0)
      s5 = run_loop(1, s4, fn s6 -> (s6.v_i < s6.v_n) end, fn s6 ->
          s7 = (:atomics.put(s6.v_a, (s6.v_i)+1, rem(elem(arg_nums, s6.v_i), arg_k)); s6)
          s8 = Map.put(s7, :v_i, (s7.v_i + 1))
          s8
      end)
      s9 = Map.put(s5, :v_scratch, new_array(s5.v_n, 0))
      s10 = Map.put(s9, :v_zwidth, 1)
      s11 = run_loop(2, s10, fn s12 -> (s12.v_zwidth < s12.v_n) end, fn s12 ->
          s13 = Map.put(s12, :v_zbase, 0)
          s14 = run_loop(3, s13, fn s15 -> (s15.v_zbase < s15.v_n) end, fn s15 ->
              s16 = Map.put(s15, :v_zmid, min(s15.v_n, (s15.v_zbase + s15.v_zwidth)))
              s17 = Map.put(s16, :v_zend, min(s16.v_n, (s16.v_zbase + (2 * s16.v_zwidth))))
              s18 = Map.put(s17, :v_zi, s17.v_zbase)
              s19 = Map.put(s18, :v_zj, s18.v_zmid)
              s20 = Map.put(s19, :v_zk, s19.v_zbase)
              s21 = run_loop(4, s20, fn s22 -> (s22.v_zk < s22.v_zend) end, fn s22 ->
                  s23 = if ((s22.v_zj >= s22.v_zend) or ((s22.v_zi < s22.v_zmid) and (:atomics.get(s22.v_a, (s22.v_zi)+1) <= :atomics.get(s22.v_a, (s22.v_zj)+1)))) do
                      s24 = (:atomics.put(s22.v_scratch, (s22.v_zk)+1, :atomics.get(s22.v_a, (s22.v_zi)+1)); s22)
                      s25 = Map.put(s24, :v_zi, (s24.v_zi + 1))
                      s25
                  else
                      s26 = (:atomics.put(s22.v_scratch, (s22.v_zk)+1, :atomics.get(s22.v_a, (s22.v_zj)+1)); s22)
                      s27 = Map.put(s26, :v_zj, (s26.v_zj + 1))
                      s27
                  end
                  s28 = Map.put(s23, :v_zk, (s23.v_zk + 1))
                  s28
              end)
              s29 = Map.put(s21, :v_zbase, (s21.v_zbase + (2 * s21.v_zwidth)))
              s29
          end)
          s30 = Map.put(s14, :v_zi, 0)
          s31 = run_loop(5, s30, fn s32 -> (s32.v_zi < s32.v_n) end, fn s32 ->
              s33 = (:atomics.put(s32.v_a, (s32.v_zi)+1, :atomics.get(s32.v_scratch, (s32.v_zi)+1)); s32)
              s34 = Map.put(s33, :v_zi, (s33.v_zi + 1))
              s34
          end)
          s35 = Map.put(s31, :v_zwidth, (s31.v_zwidth * 2))
          s35
      end)
      s36 = Map.put(s11, :v_dp, new_array(s11.v_n, 0))
      s37 = Map.put(s36, :v_ans, 1)
      s38 = Map.put(s37, :v_i, 0)
      s39 = run_loop(6, s38, fn s40 -> (s40.v_i < s40.v_n) end, fn s40 ->
          s41 = Map.put(s40, :v_x, rem(elem(arg_nums, s40.v_i), arg_k))
          s42 = Map.put(s41, :v_y, rem((arg_k - s41.v_x), arg_k))
          s43 = Map.put(s42, :v_qalo, 0)
          s44 = Map.put(s43, :v_qahi, s43.v_n)
          s45 = run_loop(7, s44, fn s46 -> (s46.v_qalo < s46.v_qahi) end, fn s46 ->
              s47 = Map.put(s46, :v_qamid, div((s46.v_qalo + s46.v_qahi), 2))
              s48 = if (:atomics.get(s47.v_a, (s47.v_qamid)+1) < s47.v_x) do
                  s49 = Map.put(s47, :v_qalo, (s47.v_qamid + 1))
                  s49
              else
                  s50 = Map.put(s47, :v_qahi, s47.v_qamid)
                  s50
              end
              s48
          end)
          s51 = Map.put(s45, :v_idx, s45.v_qalo)
          s52 = Map.put(s51, :v_qblo, 0)
          s53 = Map.put(s52, :v_qbhi, s52.v_n)
          s54 = run_loop(8, s53, fn s55 -> (s55.v_qblo < s55.v_qbhi) end, fn s55 ->
              s56 = Map.put(s55, :v_qbmid, div((s55.v_qblo + s55.v_qbhi), 2))
              s57 = if (:atomics.get(s56.v_a, (s56.v_qbmid)+1) < s56.v_y) do
                  s58 = Map.put(s56, :v_qblo, (s56.v_qbmid + 1))
                  s58
              else
                  s59 = Map.put(s56, :v_qbhi, s56.v_qbmid)
                  s59
              end
              s57
          end)
          s60 = Map.put(s54, :v_j, s54.v_qblo)
          s61 = Map.put(s60, :v_v, 1)
          s62 = if ((s61.v_j < s61.v_n) and (:atomics.get(s61.v_a, (s61.v_j)+1) == s61.v_y)) do
              s63 = Map.put(s61, :v_v, (:atomics.get(s61.v_dp, (s61.v_j)+1) + 1))
              s63
          else
              s61
          end
          s64 = (:atomics.put(s62.v_dp, (s62.v_idx)+1, max(:atomics.get(s62.v_dp, (s62.v_idx)+1), s62.v_v)); s62)
          s65 = Map.put(s64, :v_ans, max(s64.v_ans, s64.v_v))
          s66 = Map.put(s65, :v_i, (s65.v_i + 1))
          s66
      end)
      throw({:done, s39.v_ans})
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
