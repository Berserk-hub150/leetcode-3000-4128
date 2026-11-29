defmodule Solution do
  import Bitwise
  @spec count_valid_substrings(String.t()) :: integer
  def count_valid_substrings(arg_s) do
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_a, (-1))
      s3 = Map.put(s2, :v_b, (-1))
      s4 = Map.put(s3, :v_c, (-1))
      s5 = Map.put(s4, :v_ans, 0)
      s6 = Map.put(s5, :v_i, 0)
      s7 = run_loop(1, s6, fn s8 -> (s8.v_i < byte_size(arg_s)) end, fn s8 ->
          s9 = Map.put(s8, :v_x, :binary.at(arg_s, s8.v_i))
          s10 = if (s9.v_x == 97) do
              s11 = Map.put(s9, :v_a, s9.v_i)
              s11
          else
              s12 = if (s9.v_x == 98) do
                  s13 = Map.put(s9, :v_b, s9.v_a)
                  s13
              else
                  s14 = if (s9.v_x == 99) do
                      s15 = Map.put(s9, :v_c, s9.v_b)
                      s15
                  else
                      s9
                  end
                  s14
              end
              s12
          end
          s16 = Map.put(s10, :v_ans, ((s10.v_ans + s10.v_i) - s10.v_c))
          s17 = Map.put(s16, :v_i, (s16.v_i + 1))
          s17
      end)
      throw({:done, s7.v_ans})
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
