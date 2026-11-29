defmodule Solution do
  @spec aggregate_time_series([[integer]], [[integer]]) :: [[integer]]
  def aggregate_time_series(a, b), do: merge(a, b, [])

  defp merge([], b, acc), do: Enum.reverse(acc, b)
  defp merge(a, [], acc), do: Enum.reverse(acc, a)
  defp merge([[t, x] | at] = a, [[u, y] | bt] = b, acc) do
    next = [min(t, u), x + y]
    cond do
      t == u -> merge(at, bt, [next | acc])
      t < u -> merge(at, b, [next | acc])
      true -> merge(a, bt, [next | acc])
    end
  end
end
