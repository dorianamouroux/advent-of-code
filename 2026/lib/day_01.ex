defmodule Aoc.Day01 do
  @day "01"

  def part_1(path) do
    path
    |> get_things_id_product(:desc)
    |> IO.inspect(label: path)
  end

  def part_2(path) do
    path
    |> get_things_id_product(:asc)
    |> IO.inspect(label: path)
  end

  def main() do
    IO.inspect("part 1")
    part_1("inputs/day#{@day}_example.txt")
    part_1("inputs/day#{@day}_input.txt")

    IO.inspect("part 2")
    part_2("inputs/day#{@day}_example.txt")
    part_2("inputs/day#{@day}_input.txt")
  end

  defp get_things_id_product(path, order) do
    path
    |> Aoc.Parser.lines()
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_value, frequency} -> frequency end, order)
    |> Enum.take(3)
    |> Enum.product_by(fn {value, _frequency} -> value end)
  end
end
