defmodule Aoc.Day04 do
  def part_1(range) do
    range
    |> Enum.count(&is_valid_password/1)
    |> IO.inspect(label: "part 1")
  end

  def part_2(range) do
    range
    |> Enum.count(&is_valid_password_2/1)
    |> IO.inspect(label: "part 1")
  end

  def main() do
    IO.inspect("part 1")
    part_1(256310..732736)

    IO.inspect("part 2")
    part_2(256310..732736)
  end

  defp is_valid_password(password) do
    pairs = password
    |> Integer.digits()
    |> Enum.chunk_every(2, 1, :discard)

    has_pair = Enum.any?(pairs, fn [a, b] -> a == b end)
    no_decrease = Enum.all?(pairs, fn [a, b] -> a <= b end)

    has_pair and no_decrease
  end

  defp is_valid_password_2(password) do
    has_one_pair = password
    |> Integer.digits()
    |> Enum.frequencies()
    |> Enum.any?(fn {_, count} -> count == 2 end)

    has_one_pair and is_valid_password(password)
  end
end
