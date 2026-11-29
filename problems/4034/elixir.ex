defmodule Solution do
  @spec min_bishop_moves([integer], [integer]) :: integer
  def min_bishop_moves([sr, sc], [tr, tc]) do
    dr = sr - tr
    dc = sc - tc
    cond do
      rem(dr + dc, 2) != 0 -> -1
      abs(dr) == abs(dc) -> 1
      true -> 2
    end
  end
end
