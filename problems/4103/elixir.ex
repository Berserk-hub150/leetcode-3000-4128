defmodule Solution do
  import Bitwise
  @spec can_remove_all([integer], [integer], [integer]) :: boolean
  def can_remove_all(arg_typesInput, arg_colorsInput, arg_group_sizeInput) do
    arg_types = List.to_tuple(arg_typesInput)
    arg_colors = List.to_tuple(arg_colorsInput)
    arg_group_size = List.to_tuple(arg_group_sizeInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_types))
      s3 = Map.put(s2, :v_st, new_array(s2.v_n, 0))
      s4 = Map.put(s3, :v_sc, new_array(s3.v_n, 0))
      s5 = Map.put(s4, :v_counts, new_array(s4.v_n, 0))
      s6 = Map.put(s5, :v_top, 0)
      s7 = Map.put(s6, :v_i, 0)
      s8 = run_loop(1, s7, fn s9 -> (s9.v_i < s9.v_n) end, fn s9 ->
          s10 = Map.put(s9, :v_t, elem(arg_types, s9.v_i))
          s11 = Map.put(s10, :v_c, elem(arg_colors, s10.v_i))
          s12 = if ((s11.v_top == 0) or (:atomics.get(s11.v_st, ((s11.v_top - 1))+1) != s11.v_t) or (:atomics.get(s11.v_sc, ((s11.v_top - 1))+1) != s11.v_c)) do
              s13 = (:atomics.put(s11.v_st, (s11.v_top)+1, s11.v_t); s11)
              s14 = (:atomics.put(s13.v_sc, (s13.v_top)+1, s13.v_c); s13)
              s15 = (:atomics.put(s14.v_counts, (s14.v_top)+1, 0); s14)
              s16 = Map.put(s15, :v_top, (s15.v_top + 1))
              s16
          else
              s11
          end
          s17 = (:atomics.put(s12.v_counts, ((s12.v_top - 1))+1, (:atomics.get(s12.v_counts, ((s12.v_top - 1))+1) + 1)); s12)
          s18 = if (:atomics.get(s17.v_counts, ((s17.v_top - 1))+1) == elem(arg_group_size, s17.v_t)) do
              s19 = Map.put(s17, :v_top, (s17.v_top - 1))
              s19
          else
              s17
          end
          s20 = Map.put(s18, :v_i, (s18.v_i + 1))
          s20
      end)
      throw({:done, (s8.v_top == 0)})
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
