defmodule Solution do
  import Bitwise
  @spec find_mirror_exception([integer]) :: integer
  def find_mirror_exception(arg_numsInput) do
    arg_nums = List.to_tuple(arg_numsInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = Map.put(s2, :v_a, new_array(s2.v_n, 0))
      s4 = Map.put(s3, :v_i, 0)
      s5 = run_loop(1, s4, fn s6 -> (s6.v_i < s6.v_n) end, fn s6 ->
          s7 = (:atomics.put(s6.v_a, (s6.v_i)+1, elem(arg_nums, s6.v_i)); s6)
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
      s36 = Map.put(s11, :v_i, 0)
      s37 = run_loop(6, s36, fn s38 -> (s38.v_i < s38.v_n) end, fn s38 ->
          s39 = Map.put(s38, :v_x, elem(arg_nums, s38.v_i))
          s40 = Map.put(s39, :v_rev, 0)
          s41 = run_loop(7, s40, fn s42 -> (s42.v_x > 0) end, fn s42 ->
              s43 = Map.put(s42, :v_rev, ((s42.v_rev * 10) + rem(s42.v_x, 10)))
              s44 = Map.put(s43, :v_x, div(s43.v_x, 10))
              s44
          end)
          s45 = Map.put(s41, :v_qlo, 0)
          s46 = Map.put(s45, :v_qhi, s45.v_n)
          s47 = run_loop(8, s46, fn s48 -> (s48.v_qlo < s48.v_qhi) end, fn s48 ->
              s49 = Map.put(s48, :v_qmid, div((s48.v_qlo + s48.v_qhi), 2))
              s50 = if (:atomics.get(s49.v_a, (s49.v_qmid)+1) < s49.v_rev) do
                  s51 = Map.put(s49, :v_qlo, (s49.v_qmid + 1))
                  s51
              else
                  s52 = Map.put(s49, :v_qhi, s49.v_qmid)
                  s52
              end
              s50
          end)
          s53 = Map.put(s47, :v_idx, s47.v_qlo)
          s54 = if ((s53.v_idx == s53.v_n) or (:atomics.get(s53.v_a, (s53.v_idx)+1) != s53.v_rev)) do
              throw({:done, elem(arg_nums, s53.v_i)})
          else
              s53
          end
          s56 = Map.put(s54, :v_i, (s54.v_i + 1))
          s56
      end)
      throw({:done, (-1)})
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
