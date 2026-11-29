defmodule Solution do
  import Bitwise
  @spec is_palindromic(String.t()) :: boolean
  def is_palindromic(s) do
    bytes = :binary.bin_to_list(s)
    Enum.zip(bytes, Enum.reverse(bytes)) |> Enum.all?(fn {a,b} ->
      Enum.all?(0..7, fn i -> ((a >>> i) &&& 1) == ((b >>> (7-i)) &&& 1) end)
    end)
  end
end
