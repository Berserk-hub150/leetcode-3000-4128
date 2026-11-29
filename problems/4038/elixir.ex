defmodule Solution do
  @spec count_special_integers([integer]) :: integer
  def count_special_integers(nums) do
    {_, counts} = Enum.reduce(nums, {nil, %{}}, fn x, {prev, counts} ->
      {x, if(x == prev, do: counts, else: Map.update(counts, x, 1, &(&1+1)))}
    end)
    Enum.count(counts, fn {_, c} -> c == 1 end)
  end
end
