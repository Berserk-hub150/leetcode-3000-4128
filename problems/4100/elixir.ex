defmodule Solution do
  import Bitwise
  @spec min_activation_cost([[integer]], [integer]) :: integer
  def min_activation_cost(arg_edgesInput, arg_valuesInput) do
    arg_edges = arg_edgesInput |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
    arg_values = List.to_tuple(arg_valuesInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_values))
      s3 = Map.put(s2, :v_p, new_array(s2.v_n, 0))
      s4 = Map.put(s3, :v_best, new_array(s3.v_n, 9000000000000000))
      s5 = Map.put(s4, :v_i, 0)
      s6 = run_loop(1, s5, fn s7 -> (s7.v_i < s7.v_n) end, fn s7 ->
          s8 = Map.put(s7, :v_x, elem(arg_values, s7.v_i))
          s9 = Map.put(s8, :v_b, 0)
          s10 = run_loop(2, s9, fn s11 -> (s11.v_x > 0) end, fn s11 ->
              s12 = Map.put(s11, :v_x, (s11.v_x &&& (s11.v_x - 1)))
              s13 = Map.put(s12, :v_b, (1 - s12.v_b))
              s13
          end)
          s14 = (:atomics.put(s10.v_p, (s10.v_i)+1, s10.v_b); s10)
          s15 = Map.put(s14, :v_i, (s14.v_i + 1))
          s15
      end)
      s16 = Map.put(s6, :v_ans, 9000000000000000)
      s17 = Map.put(s16, :v_i, 0)
      s18 = run_loop(3, s17, fn s19 -> (s19.v_i < tuple_size(arg_edges)) end, fn s19 ->
          s20 = Map.put(s19, :v_u, elem(elem(arg_edges, s19.v_i), 0))
          s21 = Map.put(s20, :v_v, elem(elem(arg_edges, s20.v_i), 1))
          s22 = Map.put(s21, :v_w, elem(elem(arg_edges, s21.v_i), 2))
          s23 = if (:atomics.get(s22.v_p, (s22.v_u)+1) == :atomics.get(s22.v_p, (s22.v_v)+1)) do
              s24 = Map.put(s22, :v_ans, min(s22.v_ans, s22.v_w))
              s24
          else
              s25 = if (:atomics.get(s22.v_p, (s22.v_u)+1) > :atomics.get(s22.v_p, (s22.v_v)+1)) do
                  s26 = Map.put(s22, :v_u, s22.v_v)
                  s26
              else
                  s22
              end
              s27 = Map.put(s25, :v_ans, min(s25.v_ans, (:atomics.get(s25.v_best, (s25.v_u)+1) + s25.v_w)))
              s28 = (:atomics.put(s27.v_best, (s27.v_u)+1, min(:atomics.get(s27.v_best, (s27.v_u)+1), s27.v_w)); s27)
              s28
          end
          s29 = Map.put(s23, :v_i, (s23.v_i + 1))
          s29
      end)
      s30 = if (s18.v_ans == 9000000000000000) do
          throw({:done, (-1)})
      else
          s18
      end
      throw({:done, s30.v_ans})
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
