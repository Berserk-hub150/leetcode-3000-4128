defmodule Solution do
  import Bitwise
  @spec repeated_string_match(String.t(), String.t(), integer, integer) :: boolean
  def repeated_string_match(arg_a, arg_b, arg_x, arg_y) do
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_n, byte_size(arg_a))
      s3 = Map.put(s2, :v_m, byte_size(arg_b))
      s4 = Map.put(s3, :v_u, s3.v_n)
      s5 = Map.put(s4, :v_v, s4.v_m)
      s6 = run_loop(1, s5, fn s7 -> (s7.v_v > 0) end, fn s7 ->
          s8 = Map.put(s7, :v_t, rem(s7.v_u, s7.v_v))
          s9 = Map.put(s8, :v_u, s8.v_v)
          s10 = Map.put(s9, :v_v, s9.v_t)
          s10
      end)
      s11 = Map.put(s6, :v_length, min((s6.v_m * arg_y), ((s6.v_n + s6.v_m) - s6.v_u)))
      s12 = Map.put(s11, :v_count, s11.v_n)
      s13 = if (s12.v_length == ((s12.v_n + s12.v_m) - s12.v_u)) do
          s14 = Map.put(s12, :v_count, s12.v_u)
          s14
      else
          s12
      end
      s15 = Map.put(s13, :v_count, min(s13.v_count, (((s13.v_n * arg_x) - (s13.v_m * arg_y)) + 1)))
      s16 = if (s15.v_count <= 0) do
          throw({:done, false})
      else
          s15
      end
      s18 = if (s16.v_length == 0) do
          throw({:done, true})
      else
          s16
      end
      s20 = Map.put(s18, :v_f, new_array(s18.v_length, 0))
      s21 = Map.put(s20, :v_i, 1)
      s22 = Map.put(s21, :v_j, 0)
      s23 = run_loop(2, s22, fn s24 -> (s24.v_i < s24.v_length) end, fn s24 ->
          s25 = run_loop(3, s24, fn s26 -> ((s26.v_j > 0) and (:binary.at(arg_b, rem(s26.v_i, s26.v_m)) != :binary.at(arg_b, rem(s26.v_j, s26.v_m)))) end, fn s26 ->
              s27 = Map.put(s26, :v_j, :atomics.get(s26.v_f, ((s26.v_j - 1))+1))
              s27
          end)
          s28 = if (:binary.at(arg_b, rem(s25.v_i, s25.v_m)) == :binary.at(arg_b, rem(s25.v_j, s25.v_m))) do
              s29 = Map.put(s25, :v_j, (s25.v_j + 1))
              s29
          else
              s25
          end
          s30 = (:atomics.put(s28.v_f, (s28.v_i)+1, s28.v_j); s28)
          s31 = Map.put(s30, :v_i, (s30.v_i + 1))
          s31
      end)
      s32 = Map.put(s23, :v_j, 0)
      s33 = Map.put(s32, :v_i, 0)
      s34 = run_loop(4, s33, fn s35 -> (s35.v_i < ((s35.v_length + s35.v_count) - 1)) end, fn s35 ->
          s36 = run_loop(5, s35, fn s37 -> ((s37.v_j > 0) and (:binary.at(arg_a, rem(s37.v_i, s37.v_n)) != :binary.at(arg_b, rem(s37.v_j, s37.v_m)))) end, fn s37 ->
              s38 = Map.put(s37, :v_j, :atomics.get(s37.v_f, ((s37.v_j - 1))+1))
              s38
          end)
          s39 = if (:binary.at(arg_a, rem(s36.v_i, s36.v_n)) == :binary.at(arg_b, rem(s36.v_j, s36.v_m))) do
              s40 = Map.put(s36, :v_j, (s36.v_j + 1))
              s40
          else
              s36
          end
          s41 = if (s39.v_j == s39.v_length) do
              throw({:done, true})
          else
              s39
          end
          s43 = Map.put(s41, :v_i, (s41.v_i + 1))
          s43
      end)
      throw({:done, false})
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
