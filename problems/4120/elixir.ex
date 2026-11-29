defmodule Solution do
  @spec count_dominant_elements([integer]) :: integer
  def count_dominant_elements([_]), do: 1
  def count_dominant_elements([a,b|rest]), do: count([a,b|rest], if(a >= b, do: 1, else: 0))
  defp count([a,b], ans), do: ans + if(b >= a, do: 1, else: 0)
  defp count([a,b,c|rest], ans), do: count([b,c|rest], ans + if(2*b >= a+c, do: 1, else: 0))
end
