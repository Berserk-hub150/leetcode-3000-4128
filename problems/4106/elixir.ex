defmodule Solution do
  import Bitwise
  @spec find_mismatched_segments(String.t(), String.t()) :: [[String.t()]]
  def find_mismatched_segments(arg_s1, arg_s2) do
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, byte_size(arg_s1))
      s3 = Map.put(s2, :v_out, new_array((2 * s2.v_n), 0))
      s4 = Map.put(s3, :v_count, 0)
      s5 = Map.put(s4, :v_i, 0)
      s6 = run_loop(1, s5, fn s7 -> (s7.v_i < s7.v_n) end, fn s7 ->
          s8 = if (:binary.at(arg_s1, s7.v_i) == :binary.at(arg_s2, s7.v_i)) do
              s9 = Map.put(s7, :v_i, (s7.v_i + 1))
              s9
          else
              s10 = Map.put(s7, :v_j, (s7.v_i + 1))
              s11 = run_loop(2, s10, fn s12 -> ((s12.v_j < s12.v_n) and (:binary.at(arg_s1, s12.v_j) != :binary.at(arg_s2, s12.v_j))) end, fn s12 ->
                  s13 = Map.put(s12, :v_j, (s12.v_j + 1))
                  s13
              end)
              s14 = (:atomics.put(s11.v_out, ((2 * s11.v_count))+1, s11.v_i); s11)
              s15 = (:atomics.put(s14.v_out, (((2 * s14.v_count) + 1))+1, s14.v_j); s14)
              s16 = Map.put(s15, :v_count, (s15.v_count + 1))
              s17 = Map.put(s16, :v_i, s16.v_j)
              s17
          end
          s8
      end)
      throw({:done, (if s6.v_count == 0, do: [], else: Enum.map(0..(s6.v_count-1), fn ri -> [binary_part(arg_s1,:atomics.get(s6.v_out,2*ri+1),:atomics.get(s6.v_out,2*ri+2)-:atomics.get(s6.v_out,2*ri+1)),binary_part(arg_s2,:atomics.get(s6.v_out,2*ri+1),:atomics.get(s6.v_out,2*ri+2)-:atomics.get(s6.v_out,2*ri+1))] end))})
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
