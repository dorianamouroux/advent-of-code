defmodule Aoc.Day04 do
  @day "04"

  def part_1(path) do
    path
    |> Aoc.Parser.lines()
    |> Enum.sum_by(&count_instruction/1)
    |> IO.inspect(label: path)
  end

  def part_2(path) do
    path
    |> Aoc.Parser.lines()
    |> Enum.join()
    |> count_instruction()
    |> IO.inspect(label: path)
  end

  def main() do
    IO.inspect("part 1")
    part_1("inputs/day#{@day}_example_1.txt")
    part_1("inputs/day#{@day}_input.txt")

    IO.inspect("part 2")
    part_2("inputs/day#{@day}_example_2.txt")
    part_2("inputs/day#{@day}_input.txt")
  end

  defp count_instruction(barcode) do
    1..String.length(barcode)
    |> Enum.find(fn nb_instruction ->
      barcode
      |> String.to_charlist()
      |> Enum.chunk_every(nb_instruction)
      |> compare_codes()
    end)
  end

  defp compare_codes(codes) do
    0..(length(hd(codes)) - 1)
    |> Enum.all?(fn i ->
      codes
      |> Enum.map(&Enum.at(&1, i))
      |> Enum.reject(& is_nil(&1) || &1 == ??)
      |> all_same()
    end)

    # false
  end

  defp all_same([]), do: true
  defp all_same(list) do
    [head | rest] = list
    Enum.all?(rest, & &1 == head)
  end
end
