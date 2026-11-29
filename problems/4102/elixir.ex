defmodule Solution do
  import Bitwise
  @spec count_valid_substrings(String.t()) :: integer
  def count_valid_substrings(arg_s) do
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_ans, 0)
      s3 = Map.put(s2, :v_last, (-1))
      s4 = Map.put(s3, :v_i, 0)
      s5 = run_loop(1, s4, fn s6 -> (s6.v_i < byte_size(arg_s)) end, fn s6 ->
          s7 = if ((s6.v_i >= 2) and (:binary.at(arg_s, (s6.v_i - 2)) == 97) and (:binary.at(arg_s, (s6.v_i - 1)) == 98) and (:binary.at(arg_s, s6.v_i) == 99)) do
              s8 = Map.put(s6, :v_last, (s6.v_i - 2))
              s8
          else
              s6
          end
          s9 = Map.put(s7, :v_ans, ((s7.v_ans + s7.v_i) - s7.v_last))
          s10 = Map.put(s9, :v_i, (s9.v_i + 1))
          s10
      end)
      throw({:done, s5.v_ans})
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
