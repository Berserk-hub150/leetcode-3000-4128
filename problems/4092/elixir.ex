defmodule Solution do
  import Bitwise
  @spec calculate_score(integer, integer) :: integer
  def calculate_score(a,b) do
    x = bits(a, 0)
    y = bits(b, 0)
    if x >= y, do: x*y, else: div(y,x)
  end
  defp bits(0,c), do: c
  defp bits(n,c), do: bits(n &&& (n-1), c+1)
end
