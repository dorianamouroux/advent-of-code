defmodule Aoc.Day03 do
  @day "03"

  def part_1(path) do
    trees = get_trees(path)

    trees
    |> Enum.sum_by(&count_squares(trees, &1))
    |> IO.inspect(label: path)
  end

  def part_2(path) do
    trees = get_trees(path)

    trees
    |> Enum.sum_by(&count_rotated_squares(trees, &1))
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

  defp get_trees(path) do
    path
    |> Aoc.Parser.map()
    |> Aoc.Map.all_cells()
    |> Enum.filter(fn {_, value} -> value == "#" end)
    |> Enum.map(fn {pos, _} -> pos end)
    |> MapSet.new()
  end

  defp count_squares(trees, {x_from, y_from}) do
    in_same_line = Enum.filter(trees, fn {x, y} ->
      x == x_from && y > y_from
    end)

    Enum.count(in_same_line, fn {_x, y} ->
      diff = y - y_from
      bottom_left = {x_from + diff, y_from}
      bottom_right = {x_from + diff, y_from + diff}
      MapSet.member?(trees, bottom_left) && MapSet.member?(trees, bottom_right)
    end)
  end


  defp count_rotated_squares(trees, {x_from, y_from}) do
    in_same_line = Enum.filter(trees, fn {x, y} ->
      x >= x_from && y > y_from
    end)

    Enum.count(in_same_line, fn {x, y} ->
      diff_x = x - x_from
      diff_y = y - y_from
      bottom_left = {x_from + diff_y, y_from - diff_x}
      bottom_right = {x + diff_y, y - diff_x}
      MapSet.member?(trees, bottom_left) && MapSet.member?(trees, bottom_right)
    end)
  end
end
