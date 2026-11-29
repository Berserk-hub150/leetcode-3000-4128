defmodule Solution do
  import Bitwise
  @spec max_score([integer], [integer], [integer]) :: integer
  def max_score(arg_parentInput, arg_opInput, arg_scoreInput) do
    arg_parent = List.to_tuple(arg_parentInput)
    arg_op = List.to_tuple(arg_opInput)
    arg_score = List.to_tuple(arg_scoreInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_parent))
      s3 = Map.put(s2, :v_head, new_array(s2.v_n, (-1)))
      s4 = Map.put(s3, :v_link, new_array(s3.v_n, (-1)))
      s5 = Map.put(s4, :v_i, 1)
      s6 = run_loop(1, s5, fn s7 -> (s7.v_i < s7.v_n) end, fn s7 ->
          s8 = Map.put(s7, :v_p, elem(arg_parent, s7.v_i))
          s9 = (:atomics.put(s8.v_link, (s8.v_i)+1, :atomics.get(s8.v_head, (s8.v_p)+1)); s8)
          s10 = (:atomics.put(s9.v_head, (s9.v_p)+1, s9.v_i); s9)
          s11 = Map.put(s10, :v_i, (s10.v_i + 1))
          s11
      end)
      s12 = Map.put(s6, :v_order, new_array(s6.v_n, 0))
      s13 = Map.put(s12, :v_end, 1)
      s14 = Map.put(s13, :v_i, 0)
      s15 = run_loop(2, s14, fn s16 -> (s16.v_i < s16.v_end) end, fn s16 ->
          s17 = Map.put(s16, :v_u, :atomics.get(s16.v_order, (s16.v_i)+1))
          s18 = Map.put(s17, :v_v, :atomics.get(s17.v_head, (s17.v_u)+1))
          s19 = run_loop(3, s18, fn s20 -> (s20.v_v >= 0) end, fn s20 ->
              s21 = (:atomics.put(s20.v_order, (s20.v_end)+1, s20.v_v); s20)
              s22 = Map.put(s21, :v_end, (s21.v_end + 1))
              s23 = Map.put(s22, :v_v, :atomics.get(s22.v_link, (s22.v_v)+1))
              s23
          end)
          s24 = Map.put(s19, :v_i, (s19.v_i + 1))
          s24
      end)
      s25 = Map.put(s15, :v_dp, new_array(s15.v_n, 0))
      s26 = Map.put(s25, :v_i, (s25.v_n - 1))
      s27 = run_loop(4, s26, fn s28 -> (s28.v_i >= 0) end, fn s28 ->
          s29 = Map.put(s28, :v_u, :atomics.get(s28.v_order, (s28.v_i)+1))
          s30 = Map.put(s29, :v_tot, elem(arg_score, s29.v_u))
          s31 = Map.put(s30, :v_v, :atomics.get(s30.v_head, (s30.v_u)+1))
          s32 = Map.put(s31, :v_mn, 9000000000000000)
          s33 = run_loop(5, s32, fn s34 -> (s34.v_v >= 0) end, fn s34 ->
              s35 = Map.put(s34, :v_tot, (s34.v_tot + :atomics.get(s34.v_dp, (s34.v_v)+1)))
              s36 = Map.put(s35, :v_mn, min(s35.v_mn, :atomics.get(s35.v_dp, (s35.v_v)+1)))
              s37 = Map.put(s36, :v_v, :atomics.get(s36.v_link, (s36.v_v)+1))
              s37
          end)
          s38 = if (:atomics.get(s33.v_head, (s33.v_u)+1) >= 0) do
              s39 = if (elem(arg_op, s33.v_u) == 0) do
                  s40 = Map.put(s33, :v_mn, min(0, s33.v_mn))
                  s40
              else
                  s33
              end
              s41 = Map.put(s39, :v_tot, (s39.v_tot - s39.v_mn))
              s41
          else
              s33
          end
          s42 = (:atomics.put(s38.v_dp, (s38.v_u)+1, s38.v_tot); s38)
          s43 = Map.put(s42, :v_i, (s42.v_i - 1))
          s43
      end)
      throw({:done, :atomics.get(s27.v_dp, (0)+1)})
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
