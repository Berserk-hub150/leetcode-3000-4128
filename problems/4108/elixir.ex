defmodule Solution do
  import Bitwise
  @spec min_cost(integer, String.t(), [[integer]]) :: integer
  def min_cost(arg_n, arg_colors, arg_edgesInput) do
    arg_edges = arg_edgesInput |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_head, new_array(arg_n, (-1)))
      s3 = Map.put(s2, :v_to, new_array((2 * tuple_size(arg_edges)), 0))
      s4 = Map.put(s3, :v_link, new_array((2 * tuple_size(arg_edges)), 0))
      s5 = Map.put(s4, :v_i, 0)
      s6 = run_loop(1, s5, fn s7 -> (s7.v_i < tuple_size(arg_edges)) end, fn s7 ->
          s8 = Map.put(s7, :v_u, elem(elem(arg_edges, s7.v_i), 0))
          s9 = Map.put(s8, :v_v, elem(elem(arg_edges, s8.v_i), 1))
          s10 = (:atomics.put(s9.v_to, ((2 * s9.v_i))+1, s9.v_v); s9)
          s11 = (:atomics.put(s10.v_link, ((2 * s10.v_i))+1, :atomics.get(s10.v_head, (s10.v_u)+1)); s10)
          s12 = (:atomics.put(s11.v_head, (s11.v_u)+1, (2 * s11.v_i)); s11)
          s13 = (:atomics.put(s12.v_to, (((2 * s12.v_i) + 1))+1, s12.v_u); s12)
          s14 = (:atomics.put(s13.v_link, (((2 * s13.v_i) + 1))+1, :atomics.get(s13.v_head, (s13.v_v)+1)); s13)
          s15 = (:atomics.put(s14.v_head, (s14.v_v)+1, ((2 * s14.v_i) + 1)); s14)
          s16 = Map.put(s15, :v_i, (s15.v_i + 1))
          s16
      end)
      s17 = Map.put(s6, :v_parent, new_array(arg_n, (-2)))
      s18 = Map.put(s17, :v_order, new_array(arg_n, 0))
      s19 = (:atomics.put(s18.v_parent, (0)+1, (-1)); s18)
      s20 = Map.put(s19, :v_end, 1)
      s21 = Map.put(s20, :v_i, 0)
      s22 = run_loop(2, s21, fn s23 -> (s23.v_i < s23.v_end) end, fn s23 ->
          s24 = Map.put(s23, :v_u, :atomics.get(s23.v_order, (s23.v_i)+1))
          s25 = Map.put(s24, :v_e, :atomics.get(s24.v_head, (s24.v_u)+1))
          s26 = run_loop(3, s25, fn s27 -> (s27.v_e >= 0) end, fn s27 ->
              s28 = Map.put(s27, :v_v, :atomics.get(s27.v_to, (s27.v_e)+1))
              s29 = if (:atomics.get(s28.v_parent, (s28.v_v)+1) == (-2)) do
                  s30 = (:atomics.put(s28.v_parent, (s28.v_v)+1, s28.v_u); s28)
                  s31 = (:atomics.put(s30.v_order, (s30.v_end)+1, s30.v_v); s30)
                  s32 = Map.put(s31, :v_end, (s31.v_end + 1))
                  s32
              else
                  s28
              end
              s33 = Map.put(s29, :v_e, :atomics.get(s29.v_link, (s29.v_e)+1))
              s33
          end)
          s34 = Map.put(s26, :v_i, (s26.v_i + 1))
          s34
      end)
      s35 = Map.put(s22, :v_size, new_array(arg_n, 1))
      s36 = Map.put(s35, :v_dp, new_array(arg_n, 0))
      s37 = Map.put(s36, :v_total, 0)
      s38 = Map.put(s37, :v_mn, 0)
      s39 = Map.put(s38, :v_i, (arg_n - 1))
      s40 = run_loop(4, s39, fn s41 -> (s41.v_i >= 0) end, fn s41 ->
          s42 = Map.put(s41, :v_u, :atomics.get(s41.v_order, (s41.v_i)+1))
          s43 = Map.put(s42, :v_e, :atomics.get(s42.v_head, (s42.v_u)+1))
          s44 = run_loop(5, s43, fn s45 -> (s45.v_e >= 0) end, fn s45 ->
              s46 = Map.put(s45, :v_v, :atomics.get(s45.v_to, (s45.v_e)+1))
              s47 = if (:atomics.get(s46.v_parent, (s46.v_v)+1) == s46.v_u) do
                  s48 = (:atomics.put(s46.v_size, (s46.v_u)+1, (:atomics.get(s46.v_size, (s46.v_u)+1) + :atomics.get(s46.v_size, (s46.v_v)+1))); s46)
                  s49 = (:atomics.put(s48.v_dp, (s48.v_u)+1, (:atomics.get(s48.v_dp, (s48.v_u)+1) + min(0, :atomics.get(s48.v_dp, (s48.v_v)+1)))); s48)
                  s49
              else
                  s46
              end
              s50 = Map.put(s47, :v_e, :atomics.get(s47.v_link, (s47.v_e)+1))
              s50
          end)
          s51 = if (:binary.at(arg_colors, s44.v_u) == 82) do
              s52 = Map.put(s44, :v_total, (s44.v_total + :atomics.get(s44.v_size, (s44.v_u)+1)))
              s53 = (:atomics.put(s52.v_dp, (s52.v_u)+1, (:atomics.get(s52.v_dp, (s52.v_u)+1) - :atomics.get(s52.v_size, (s52.v_u)+1))); s52)
              s53
          else
              s54 = (:atomics.put(s44.v_dp, (s44.v_u)+1, (:atomics.get(s44.v_dp, (s44.v_u)+1) + :atomics.get(s44.v_size, (s44.v_u)+1))); s44)
              s54
          end
          s55 = Map.put(s51, :v_mn, min(s51.v_mn, :atomics.get(s51.v_dp, (s51.v_u)+1)))
          s56 = Map.put(s55, :v_i, (s55.v_i - 1))
          s56
      end)
      throw({:done, (s40.v_total + s40.v_mn)})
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
