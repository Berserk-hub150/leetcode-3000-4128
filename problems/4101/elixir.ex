defmodule Solution do
  import Bitwise
  @spec find_disappeared_numbers([integer], integer, integer) :: [[integer]]
  def find_disappeared_numbers(arg_numsInput, arg_lower, arg_upper) do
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
      s36 = Map.put(s11, :v_out, new_array((2 * (s11.v_n + 1)), 0))
      s37 = Map.put(s36, :v_count, 0)
      s38 = Map.put(s37, :v_pre, arg_lower)
      s39 = Map.put(s38, :v_i, 0)
      s40 = run_loop(6, s39, fn s41 -> (s41.v_i < s41.v_n) end, fn s41 ->
          s42 = Map.put(s41, :v_x, :atomics.get(s41.v_a, (s41.v_i)+1))
          s43 = if ((s42.v_x >= arg_lower) and (s42.v_x <= arg_upper)) do
              s44 = if (s42.v_x > s42.v_pre) do
                  s45 = (:atomics.put(s42.v_out, ((2 * s42.v_count))+1, s42.v_pre); s42)
                  s46 = (:atomics.put(s45.v_out, (((2 * s45.v_count) + 1))+1, (s45.v_x - 1)); s45)
                  s47 = Map.put(s46, :v_count, (s46.v_count + 1))
                  s47
              else
                  s42
              end
              s48 = Map.put(s44, :v_pre, max(s44.v_pre, (s44.v_x + 1)))
              s48
          else
              s42
          end
          s49 = Map.put(s43, :v_i, (s43.v_i + 1))
          s49
      end)
      s50 = if (s40.v_pre <= arg_upper) do
          s51 = (:atomics.put(s40.v_out, ((2 * s40.v_count))+1, s40.v_pre); s40)
          s52 = (:atomics.put(s51.v_out, (((2 * s51.v_count) + 1))+1, arg_upper); s51)
          s53 = Map.put(s52, :v_count, (s52.v_count + 1))
          s53
      else
          s40
      end
      throw({:done, (if s50.v_count == 0, do: [], else: Enum.map(0..(s50.v_count-1), fn ri -> [:atomics.get(s50.v_out,2*ri+1),:atomics.get(s50.v_out,2*ri+2)] end))})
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
