defmodule Solution do
  import Bitwise
  @spec min_set_bits([integer], integer) :: integer
  def min_set_bits(arg_numsInput, arg_k) do
    arg_nums = List.to_tuple(arg_numsInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_bits, 1)
      s3 = Map.put(s2, :v_mx, 0)
      s4 = Map.put(s3, :v_i, 0)
      s5 = run_loop(1, s4, fn s6 -> (s6.v_i < tuple_size(arg_nums)) end, fn s6 ->
          s7 = Map.put(s6, :v_mx, max(s6.v_mx, elem(arg_nums, s6.v_i)))
          s8 = Map.put(s7, :v_i, (s7.v_i + 1))
          s8
      end)
      s9 = run_loop(2, s5, fn s10 -> ((1 <<< s10.v_bits) <= s10.v_mx) end, fn s10 ->
          s11 = Map.put(s10, :v_bits, (s10.v_bits + 1))
          s11
      end)
      s12 = Map.put(s9, :v_size, (1 <<< s9.v_bits))
      s13 = Map.put(s12, :v_counts, new_array(s12.v_bits, 0))
      s14 = Map.put(s13, :v_bad, new_array(s13.v_size, 0))
      s15 = Map.put(s14, :v_i, 0)
      s16 = run_loop(3, s15, fn s17 -> (s17.v_i < tuple_size(arg_nums)) end, fn s17 ->
          s18 = Map.put(s17, :v_x, elem(arg_nums, s17.v_i))
          s19 = Map.put(s18, :v_b, 0)
          s20 = Map.put(s19, :v_mask, 0)
          s21 = run_loop(4, s20, fn s22 -> (s22.v_b < s22.v_bits) end, fn s22 ->
              s23 = (:atomics.put(s22.v_counts, (s22.v_b)+1, (:atomics.get(s22.v_counts, (s22.v_b)+1) + ((s22.v_x >>> s22.v_b) &&& 1))); s22)
              s24 = if (s23.v_i >= arg_k) do
                  s25 = (:atomics.put(s23.v_counts, (s23.v_b)+1, (:atomics.get(s23.v_counts, (s23.v_b)+1) - ((elem(arg_nums, (s23.v_i - arg_k)) >>> s23.v_b) &&& 1))); s23)
                  s25
              else
                  s23
              end
              s26 = if (:atomics.get(s24.v_counts, (s24.v_b)+1) == arg_k) do
                  s27 = Map.put(s24, :v_mask, (s24.v_mask ||| (1 <<< s24.v_b)))
                  s27
              else
                  s24
              end
              s28 = Map.put(s26, :v_b, (s26.v_b + 1))
              s28
          end)
          s29 = if (s21.v_i >= (arg_k - 1)) do
              s30 = if (s21.v_mask == 0) do
                  throw({:done, (-1)})
              else
                  s21
              end
              s32 = (:atomics.put(s30.v_bad, (s30.v_mask)+1, 1); s30)
              s32
          else
              s21
          end
          s33 = Map.put(s29, :v_i, (s29.v_i + 1))
          s33
      end)
      s34 = Map.put(s16, :v_b, 0)
      s35 = run_loop(5, s34, fn s36 -> (s36.v_b < s36.v_bits) end, fn s36 ->
          s37 = Map.put(s36, :v_step, (1 <<< s36.v_b))
          s38 = Map.put(s37, :v_base, 0)
          s39 = run_loop(6, s38, fn s40 -> (s40.v_base < s40.v_size) end, fn s40 ->
              s41 = Map.put(s40, :v_i, s40.v_base)
              s42 = run_loop(7, s41, fn s43 -> (s43.v_i < (s43.v_base + s43.v_step)) end, fn s43 ->
                  s44 = (:atomics.put(s43.v_bad, ((s43.v_i + s43.v_step))+1, (:atomics.get(s43.v_bad, ((s43.v_i + s43.v_step))+1) ||| :atomics.get(s43.v_bad, (s43.v_i)+1))); s43)
                  s45 = Map.put(s44, :v_i, (s44.v_i + 1))
                  s45
              end)
              s46 = Map.put(s42, :v_base, (s42.v_base + (2 * s42.v_step)))
              s46
          end)
          s47 = Map.put(s39, :v_b, (s39.v_b + 1))
          s47
      end)
      s48 = Map.put(s35, :v_ans, s35.v_bits)
      s49 = Map.put(s48, :v_y, 1)
      s50 = run_loop(8, s49, fn s51 -> (s51.v_y < s51.v_size) end, fn s51 ->
          s52 = if (:atomics.get(s51.v_bad, (bxor((s51.v_size - 1), s51.v_y))+1) == 0) do
              s53 = Map.put(s51, :v_c, 0)
              s54 = Map.put(s53, :v_x, s53.v_y)
              s55 = run_loop(9, s54, fn s56 -> (s56.v_x > 0) end, fn s56 ->
                  s57 = Map.put(s56, :v_x, (s56.v_x &&& (s56.v_x - 1)))
                  s58 = Map.put(s57, :v_c, (s57.v_c + 1))
                  s58
              end)
              s59 = Map.put(s55, :v_ans, min(s55.v_ans, s55.v_c))
              s59
          else
              s51
          end
          s60 = Map.put(s52, :v_y, (s52.v_y + 1))
          s60
      end)
      throw({:done, s50.v_ans})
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
