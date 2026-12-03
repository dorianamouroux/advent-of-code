defmodule Aoc.Day01 do
  @day "01"

  def part_1(path) do
    path
    |> Aoc.Parser.lines()
    |> Enum.map(&String.to_integer/1)
    |> Enum.sum_by(&compute_fuel/1)
    |> IO.inspect(label: path)
  end

  def part_2(path) do
    path
    |> Aoc.Parser.lines()
    |> Enum.map(&String.to_integer/1)
    |> Enum.sum_by(&compute_fuel_recursive/1)
    |> IO.inspect(label: path)
  end

  def main() do
    IO.inspect("part 1")
    part_1("inputs/day#{@day}_input.txt")

    IO.inspect("part 2")
    part_2("inputs/day#{@day}_input.txt")
  end

  defp compute_fuel(number) do
    floor(number / 3) - 2
  end

  defp compute_fuel_recursive(number) do
    fuel = compute_fuel(number)
    if fuel > 0 do
      fuel + compute_fuel_recursive(fuel)
    else
      0
    end
  end
end
