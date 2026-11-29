defmodule Solution do
  @spec count_valid_prefixes(String.t()) :: integer
  def count_valid_prefixes(s) do
    {_, ans} = Enum.reduce(:binary.bin_to_list(s), {0, 0}, fn c, {b, ans} ->
      next = b + if(c == ?1, do: 1, else: -1)
      {next, ans + if(abs(next) <= 1, do: 1, else: 0)}
    end)
    ans
  end
end
