defmodule Solution do
  import Bitwise
  @spec min_range(integer, integer, integer) :: integer
  def min_range(arg_a, arg_b, arg_c) do
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_lo, min(arg_a, min(arg_b, arg_c)))
      s3 = Map.put(s2, :v_hi, max(arg_a, max(arg_b, arg_c)))
      s4 = Map.put(s3, :v_mid, ((((arg_a + arg_b) + arg_c) - s3.v_lo) - s3.v_hi))
      throw({:done, min((s4.v_hi - s4.v_lo), s4.v_mid)})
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
