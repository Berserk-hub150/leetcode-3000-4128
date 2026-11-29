defmodule Solution do
  import Bitwise
  @spec min_operations([integer], [integer], integer) :: integer
  def min_operations(arg_numsInput, arg_lockedInput, arg_k) do
    arg_nums = List.to_tuple(arg_numsInput)
    arg_locked = List.to_tuple(arg_lockedInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = Map.put(s2, :v_bit, new_array((s2.v_n + 1), 0))
      s4 = Map.put(s3, :v_inv, 0)
      s5 = Map.put(s4, :v_i, (s4.v_n - 1))
      s6 = run_loop(1, s5, fn s7 -> (s7.v_i >= 0) end, fn s7 ->
          s8 = Map.put(s7, :v_x, (elem(arg_nums, s7.v_i) - 1))
          s9 = run_loop(2, s8, fn s10 -> (s10.v_x > 0) end, fn s10 ->
              s11 = Map.put(s10, :v_inv, (s10.v_inv + :atomics.get(s10.v_bit, (s10.v_x)+1)))
              s12 = Map.put(s11, :v_x, (s11.v_x - (s11.v_x &&& (-s11.v_x))))
              s12
          end)
          s13 = Map.put(s9, :v_x, elem(arg_nums, s9.v_i))
          s14 = run_loop(3, s13, fn s15 -> (s15.v_x <= s15.v_n) end, fn s15 ->
              s16 = (:atomics.put(s15.v_bit, (s15.v_x)+1, (:atomics.get(s15.v_bit, (s15.v_x)+1) + 1)); s15)
              s17 = Map.put(s16, :v_x, (s16.v_x + (s16.v_x &&& (-s16.v_x))))
              s17
          end)
          s18 = Map.put(s14, :v_i, (s14.v_i - 1))
          s18
      end)
      s19 = Map.put(s6, :v_cnt, 0)
      s20 = Map.put(s19, :v_mx, 0)
      s21 = Map.put(s20, :v_start, 0)
      s22 = Map.put(s21, :v_i, 0)
      s23 = run_loop(4, s22, fn s24 -> (s24.v_i < s24.v_n) end, fn s24 ->
          s25 = Map.put(s24, :v_mx, max(s24.v_mx, elem(arg_nums, s24.v_i)))
          s26 = if (s25.v_mx == (s25.v_i + 1)) do
              s27 = if (s25.v_i > s25.v_start) do
                  s28 = Map.put(s25, :v_j, s25.v_start)
                  s29 = run_loop(5, s28, fn s30 -> (s30.v_j <= s30.v_i) end, fn s30 ->
                      s31 = Map.put(s30, :v_cnt, (s30.v_cnt + elem(arg_locked, s30.v_j)))
                      s32 = Map.put(s31, :v_j, (s31.v_j + 1))
                      s32
                  end)
                  s29
              else
                  s25
              end
              s33 = Map.put(s27, :v_start, (s27.v_i + 1))
              s33
          else
              s25
          end
          s34 = Map.put(s26, :v_i, (s26.v_i + 1))
          s34
      end)
      s35 = if (s23.v_cnt > arg_k) do
          throw({:done, (-1)})
      else
          s23
      end
      throw({:done, (s35.v_cnt + s35.v_inv)})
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
