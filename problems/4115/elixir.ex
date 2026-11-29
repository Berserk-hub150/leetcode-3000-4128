defmodule Solution do
  import Bitwise
  @spec sum_of_good_integers(integer, integer) :: integer
  def sum_of_good_integers(arg_n, arg_k) do
    s1 = %{}
    try do
      s2 = Map.put(s1, :v_mod, 1000000007)
      s3 = Map.put(s2, :v_hi, (arg_n + arg_k))
      s4 = Map.put(s3, :v_lo, (max(1, (arg_n - arg_k)) - 1))
      s5 = Map.put(s4, :v_weight, 1)
      s6 = run_loop(1, s5, fn s7 -> ((s7.v_weight * 2) <= s7.v_hi) end, fn s7 ->
          s8 = Map.put(s7, :v_weight, (s7.v_weight * 2))
          s8
      end)
      s9 = Map.put(s6, :v_ans, 0)
      s10 = Map.put(s9, :v_side, 0)
      s11 = run_loop(2, s10, fn s12 -> (s12.v_side < 2) end, fn s12 ->
          s13 = Map.put(s12, :v_bound, s12.v_hi)
          s14 = if (s13.v_side == 1) do
              s15 = Map.put(s13, :v_bound, s13.v_lo)
              s15
          else
              s13
          end
          s16 = Map.put(s14, :v_ct0, 0)
          s17 = Map.put(s16, :v_ct1, 1)
          s18 = Map.put(s17, :v_sum0, 0)
          s19 = Map.put(s18, :v_sum1, 0)
          s20 = Map.put(s19, :v_w, s19.v_weight)
          s21 = run_loop(3, s20, fn s22 -> (s22.v_w > 0) end, fn s22 ->
              s23 = Map.put(s22, :v_bn, rem(div(arg_n, s22.v_w), 2))
              s24 = Map.put(s23, :v_bv, rem(div(s23.v_bound, s23.v_w), 2))
              s25 = Map.put(s24, :v_nct0, 0)
              s26 = Map.put(s25, :v_nct1, 0)
              s27 = Map.put(s26, :v_nsum0, 0)
              s28 = Map.put(s27, :v_nsum1, 0)
              s29 = Map.put(s28, :v_tight, 0)
              s30 = run_loop(4, s29, fn s31 -> (s31.v_tight < 2) end, fn s31 ->
                  s32 = Map.put(s31, :v_cnt, s31.v_ct0)
                  s33 = Map.put(s32, :v_total, s32.v_sum0)
                  s34 = Map.put(s33, :v_up, 1)
                  s35 = if (s34.v_tight == 1) do
                      s36 = Map.put(s34, :v_cnt, s34.v_ct1)
                      s37 = Map.put(s36, :v_total, s36.v_sum1)
                      s38 = Map.put(s37, :v_up, s37.v_bv)
                      s38
                  else
                      s34
                  end
                  s39 = Map.put(s35, :v_cur, 0)
                  s40 = run_loop(5, s39, fn s41 -> (s41.v_cur <= s41.v_up) end, fn s41 ->
                      s42 = if ((s41.v_cur == 0) or (s41.v_bn == 0)) do
                          s43 = Map.put(s41, :v_val, rem((s41.v_total + rem(s41.v_cnt * rem((s41.v_cur * s41.v_w), s41.v_mod), s41.v_mod)), s41.v_mod))
                          s44 = if ((s43.v_tight == 1) and (s43.v_cur == s43.v_up)) do
                              s45 = Map.put(s43, :v_nct1, rem((s43.v_nct1 + s43.v_cnt), s43.v_mod))
                              s46 = Map.put(s45, :v_nsum1, rem((s45.v_nsum1 + s45.v_val), s45.v_mod))
                              s46
                          else
                              s47 = Map.put(s43, :v_nct0, rem((s43.v_nct0 + s43.v_cnt), s43.v_mod))
                              s48 = Map.put(s47, :v_nsum0, rem((s47.v_nsum0 + s47.v_val), s47.v_mod))
                              s48
                          end
                          s44
                      else
                          s41
                      end
                      s49 = Map.put(s42, :v_cur, (s42.v_cur + 1))
                      s49
                  end)
                  s50 = Map.put(s40, :v_tight, (s40.v_tight + 1))
                  s50
              end)
              s51 = Map.put(s30, :v_ct0, s30.v_nct0)
              s52 = Map.put(s51, :v_ct1, s51.v_nct1)
              s53 = Map.put(s52, :v_sum0, s52.v_nsum0)
              s54 = Map.put(s53, :v_sum1, s53.v_nsum1)
              s55 = Map.put(s54, :v_w, div(s54.v_w, 2))
              s55
          end)
          s56 = Map.put(s21, :v_total, rem((s21.v_sum0 + s21.v_sum1), s21.v_mod))
          s57 = if (s56.v_side == 0) do
              s58 = Map.put(s56, :v_ans, s56.v_total)
              s58
          else
              s59 = Map.put(s56, :v_ans, rem(((s56.v_ans - s56.v_total) + s56.v_mod), s56.v_mod))
              s59
          end
          s60 = Map.put(s57, :v_side, (s57.v_side + 1))
          s60
      end)
      throw({:done, s11.v_ans})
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
