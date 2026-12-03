defmodule Aoc.Day02 do
  @day "02"
  @waypoints String.to_charlist("roygbv")
  @nb_waypoints 6

  def part_1(path) do
    path
    |> Aoc.Parser.read_file()
    |> String.to_charlist()
    |> compute_for_program()
    |> IO.inspect(label: path)
  end

  def part_2(path) do
    path
    |> Aoc.Parser.read_file()
    |> String.to_charlist()
    |> optimize()
    |> compute_for_program()
    |> IO.inspect(label: path)
  end

  def main() do
    IO.inspect("part 1")
    part_1("inputs/day#{@day}_example_1.txt")
    part_1("inputs/day#{@day}_example_2.txt")
    part_1("inputs/day#{@day}_example_3.txt")
    part_1("inputs/day#{@day}_example_4.txt")
    part_1("inputs/day#{@day}_input.txt")

    IO.inspect("part 2")
    part_2("inputs/day#{@day}_example_5.txt")
    part_2("inputs/day#{@day}_example_6.txt")
    part_2("inputs/day#{@day}_example_7.txt")
    part_2("inputs/day#{@day}_example_8.txt")
    part_2("inputs/day#{@day}_input.txt")
  end

  defp compute_for_program(program) do
    Enum.reduce(program, 0, fn current, total ->
      pos = Enum.find_index(@waypoints, & &1 == current)
      current_led = rem(total, @nb_waypoints)

      if pos > current_led do
          total + (pos - current_led)
      else
          total + (6 - current_led + pos)
      end

    end)
  end

  defp optimize(program) do
    Enum.sort_by(program, fn value ->
      if value == ?r do
        -1
      else
        @waypoints
        |> Enum.reverse()
        |> Enum.find_index(& &1 == value)
      end
    end)
  end
end
