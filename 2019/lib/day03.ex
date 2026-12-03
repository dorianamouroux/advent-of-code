defmodule Aoc.Day03 do
  @day "03"

  def part_1(path) do
    [w1, w2] = path
    |> Aoc.Parser.lines()
    |> Enum.map(&draw_wire/1)

    MapSet.new(w1)
    |> MapSet.intersection(MapSet.new(w2))
    |> MapSet.to_list()
    |> Enum.map(fn {x, y} -> abs(x) + abs(y) end)
    |> Enum.min()
    |> IO.inspect(label: "draw_wire")
  end

  def part_2(path) do
    [w1, w2] = path
    |> Aoc.Parser.lines()
    |> Enum.map(&draw_wire/1)

    MapSet.new(w1)
    |> MapSet.intersection(MapSet.new(w2))
    |> MapSet.to_list()
    |> Enum.map(fn intersection ->
      i = Enum.find_index(w1, & &1 == intersection) + 1
      j = Enum.find_index(w2, & &1 == intersection) + 1
      i + j
    end)
    |> Enum.min()
    |> IO.inspect(label: path)
  end

  defp draw_wire(wire) do
    wire
    |> String.split(",")
    |> Enum.reduce({[], {0, 0}}, fn instruction, {positions, {x, y}} ->
      {direction, distance} = String.split_at(instruction, 1)
      distance = String.to_integer(distance)

      new_positions = Enum.map(1..distance, fn i ->
        case direction do
          "U" -> {x, y - i}
          "D" -> {x, y + i}
          "L" -> {x - i, y}
          "R" -> {x + i, y}
        end
      end)

      last_position = Enum.at(new_positions, -1)

      {positions ++ new_positions, last_position}
    end)
    |> elem(0)
  end

  def main() do
    IO.inspect("part 1")
    part_1("inputs/day#{@day}_input.txt")

    IO.inspect("part 2")
    part_2("inputs/day#{@day}_input.txt")
  end
end
