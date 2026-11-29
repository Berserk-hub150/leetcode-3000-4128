defmodule Solution do
  @spec peak_valley_difference([integer]) :: integer
  def peak_valley_difference(nums) do
    nums |> Enum.chunk_every(3, 1, :discard) |> Enum.reduce(0, fn [a,b,c], ans ->
      cond do
        a < b and b > c -> ans + b
        a > b and b < c -> ans - b
        true -> ans
      end
    end)
  end
end
