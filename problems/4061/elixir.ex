defmodule Solution do
  @spec min_queen_moves([integer], [integer]) :: integer
  def min_queen_moves([sr, sc], [tr, tc]) do
    dr = sr - tr
    dc = sc - tc
    cond do
      dr == 0 and dc == 0 -> 0
      dr == 0 or dc == 0 or abs(dr) == abs(dc) -> 1
      true -> 2
    end
  end
end
