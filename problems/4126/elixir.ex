defmodule Solution do
  import Bitwise
  @spec count_valid_strings(integer, integer) :: integer
  def count_valid_strings(arg_n, arg_k) do
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_mod, 1000000007)
      s3 = Map.put(s2, :v_first, min(arg_n, arg_k))
      s4 = Map.put(s3, :v_ans, 1)
      s5 = Map.put(s4, :v_side, 0)
      s6 = run_loop(1, s5, fn s7 -> (s7.v_side < 2) end, fn s7 ->
          s8 = Map.put(s7, :v_a, 26)
          s9 = Map.put(s8, :v_exp, s8.v_first)
          s10 = if (s9.v_side == 1) do
              s11 = Map.put(s9, :v_a, 25)
              s12 = Map.put(s11, :v_exp, (arg_n - s11.v_first))
              s12
          else
              s9
          end
          s13 = run_loop(2, s10, fn s14 -> (s14.v_exp > 0) end, fn s14 ->
              s15 = if (rem(s14.v_exp, 2) == 1) do
                  s16 = Map.put(s14, :v_ans, rem(s14.v_ans * s14.v_a, s14.v_mod))
                  s16
              else
                  s14
              end
              s17 = Map.put(s15, :v_a, rem(s15.v_a * s15.v_a, s15.v_mod))
              s18 = Map.put(s17, :v_exp, div(s17.v_exp, 2))
              s18
          end)
          s19 = Map.put(s13, :v_side, (s13.v_side + 1))
          s19
      end)
      throw({:done, s6.v_ans})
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
