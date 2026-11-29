defmodule Solution do
  import Bitwise
  @spec range_weighted_sum([integer], [[integer]]) :: [integer]
  def range_weighted_sum(arg_numsInput, arg_queriesInput) do
    arg_nums = List.to_tuple(arg_numsInput)
    arg_queries = arg_queriesInput |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_nums))
      s3 = Map.put(s2, :v_a, new_array(s2.v_n, 0))
      s4 = Map.put(s3, :v_s, new_array((s3.v_n + 1), 0))
      s5 = Map.put(s4, :v_w, new_array((s4.v_n + 1), 0))
      s6 = Map.put(s5, :v_i, 0)
      s7 = run_loop(1, s6, fn s8 -> (s8.v_i < s8.v_n) end, fn s8 ->
          s9 = (:atomics.put(s8.v_a, (s8.v_i)+1, elem(arg_nums, s8.v_i)); s8)
          s10 = Map.put(s9, :v_j, (s9.v_i + 1))
          s11 = Map.put(s10, :v_d, :atomics.get(s10.v_a, (s10.v_i)+1))
          s12 = Map.put(s11, :v_wd, (s11.v_j * s11.v_d))
          s13 = run_loop(2, s12, fn s14 -> (s14.v_j <= s14.v_n) end, fn s14 ->
              s15 = (:atomics.put(s14.v_s, (s14.v_j)+1, (:atomics.get(s14.v_s, (s14.v_j)+1) + s14.v_d)); s14)
              s16 = (:atomics.put(s15.v_w, (s15.v_j)+1, (:atomics.get(s15.v_w, (s15.v_j)+1) + s15.v_wd)); s15)
              s17 = Map.put(s16, :v_j, (s16.v_j + (s16.v_j &&& (-s16.v_j))))
              s17
          end)
          s18 = Map.put(s13, :v_i, (s13.v_i + 1))
          s18
      end)
      s19 = Map.put(s7, :v_out, new_array(tuple_size(arg_queries), 0))
      s20 = Map.put(s19, :v_count, 0)
      s21 = Map.put(s20, :v_q, 0)
      s22 = run_loop(3, s21, fn s23 -> (s23.v_q < tuple_size(arg_queries)) end, fn s23 ->
          s24 = Map.put(s23, :v_op, elem(elem(arg_queries, s23.v_q), 0))
          s25 = Map.put(s24, :v_l, elem(elem(arg_queries, s24.v_q), 1))
          s26 = Map.put(s25, :v_r, elem(elem(arg_queries, s25.v_q), 2))
          s27 = if (s26.v_op == 1) do
              s28 = Map.put(s26, :v_d, (s26.v_r - :atomics.get(s26.v_a, (s26.v_l)+1)))
              s29 = (:atomics.put(s28.v_a, (s28.v_l)+1, s28.v_r); s28)
              s30 = Map.put(s29, :v_j, (s29.v_l + 1))
              s31 = Map.put(s30, :v_wd, (s30.v_j * s30.v_d))
              s32 = run_loop(4, s31, fn s33 -> (s33.v_j <= s33.v_n) end, fn s33 ->
                  s34 = (:atomics.put(s33.v_s, (s33.v_j)+1, (:atomics.get(s33.v_s, (s33.v_j)+1) + s33.v_d)); s33)
                  s35 = (:atomics.put(s34.v_w, (s34.v_j)+1, (:atomics.get(s34.v_w, (s34.v_j)+1) + s34.v_wd)); s34)
                  s36 = Map.put(s35, :v_j, (s35.v_j + (s35.v_j &&& (-s35.v_j))))
                  s36
              end)
              s32
          else
              s37 = Map.put(s26, :v_p, 0)
              s38 = Map.put(s37, :v_total, 0)
              s39 = Map.put(s38, :v_j, (s38.v_r + 1))
              s40 = run_loop(5, s39, fn s41 -> (s41.v_j > 0) end, fn s41 ->
                  s42 = Map.put(s41, :v_p, (s41.v_p + :atomics.get(s41.v_s, (s41.v_j)+1)))
                  s43 = Map.put(s42, :v_total, (s42.v_total + :atomics.get(s42.v_w, (s42.v_j)+1)))
                  s44 = Map.put(s43, :v_j, (s43.v_j - (s43.v_j &&& (-s43.v_j))))
                  s44
              end)
              s45 = Map.put(s40, :v_j, s40.v_l)
              s46 = run_loop(6, s45, fn s47 -> (s47.v_j > 0) end, fn s47 ->
                  s48 = Map.put(s47, :v_p, (s47.v_p - :atomics.get(s47.v_s, (s47.v_j)+1)))
                  s49 = Map.put(s48, :v_total, (s48.v_total - :atomics.get(s48.v_w, (s48.v_j)+1)))
                  s50 = Map.put(s49, :v_j, (s49.v_j - (s49.v_j &&& (-s49.v_j))))
                  s50
              end)
              s51 = (:atomics.put(s46.v_out, (s46.v_count)+1, (s46.v_total - (s46.v_l * s46.v_p))); s46)
              s52 = Map.put(s51, :v_count, (s51.v_count + 1))
              s52
          end
          s53 = Map.put(s27, :v_q, (s27.v_q + 1))
          s53
      end)
      throw({:done, (if s22.v_count == 0, do: [], else: Enum.map(0..(s22.v_count-1), fn ri -> :atomics.get(s22.v_out,ri+1) end))})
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
