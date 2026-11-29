defmodule Solution do
  import Bitwise
  @spec assign_umbrella([integer]) :: [String.t()]
  def assign_umbrella(arg_rainInput) do
    arg_rain = List.to_tuple(arg_rainInput)
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, tuple_size(arg_rain))
      s3 = Map.put(s2, :v_out, new_array(s2.v_n, 0))
      s4 = Map.put(s3, :v_a, 0)
      s5 = Map.put(s4, :v_b, 0)
      s6 = Map.put(s5, :v_i, 0)
      s7 = run_loop(1, s6, fn s8 -> (s8.v_i < s8.v_n) end, fn s8 ->
          s9 = if (elem(arg_rain, s8.v_i) == 0) do
              s10 = (:atomics.put(s8.v_out, (s8.v_i)+1, 0); s8)
              s10
          else
              s11 = if ((s8.v_a <= s8.v_b) and ((s8.v_i + 1) < s8.v_n) and (elem(arg_rain, (s8.v_i + 1)) == 1)) do
                  s12 = (:atomics.put(s8.v_out, (s8.v_i)+1, 1); s8)
                  s13 = Map.put(s12, :v_a, (s12.v_a + 1))
                  s13
              else
                  s14 = (:atomics.put(s8.v_out, (s8.v_i)+1, 2); s8)
                  s15 = Map.put(s14, :v_b, (s14.v_b + 1))
                  s15
              end
              s11
          end
          s16 = Map.put(s9, :v_i, (s9.v_i + 1))
          s16
      end)
      throw({:done, (if s7.v_n == 0, do: [], else: Enum.map(0..(s7.v_n-1), fn ri -> elem({"None", "Alice", "Bob"}, :atomics.get(s7.v_out,ri+1)) end))})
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
