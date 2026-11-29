defmodule Solution do
  @spec largest_integer(integer, integer) :: integer
  def largest_integer(n, s) when s > 9 * n, do: -1
  def largest_integer(n, s), do: build_largest(n, s, 0)

  defp build_largest(0, _, result), do: result
  defp build_largest(n, s, result) do
    digit = min(9, s)
    build_largest(n - 1, s - digit, result * 10 + digit)
  end
end
