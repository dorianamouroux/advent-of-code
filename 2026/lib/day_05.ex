defmodule Aoc.Day05 do
  @day "05"

  def part_1(path) do
    path
    |> compute_for_n_presses(3)
    |> IO.inspect(label: path)
  end

  def part_2(path) do
    path
    |> compute_for_n_presses(100)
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

  defp compute_for_n_presses(path, max_presses) do
    instructions = parse(path)

    Enum.reduce_while(1..max_presses, MapSet.new([0]), fn _i, all_numbers ->
      new_all_numbers = all_numbers
      |> Enum.map(fn number -> Enum.map(instructions, &execute(number, &1)) end)
      |> List.flatten()
      |> MapSet.new()

      new_set = MapSet.union(new_all_numbers, all_numbers)
      should_stop? = MapSet.size(new_set) == MapSet.size(all_numbers)

      {if(should_stop?, do: :halt, else: :cont), new_set}
    end)
    |> Enum.sum()
  end

  defp execute(number, instruction) do
    res = case instruction do
      :bksp -> floor(number/10)
      {:mul, a} -> number * a
      {:div, a} -> floor(number / a)
      {:number, a} -> (number * 10) + a
      {:replace, a, b} ->
        number
        |> Integer.to_string()
        |> String.replace(a, b)
        |> String.to_integer()
      :oct ->
        number
        |> Integer.to_string(8)
        |> String.to_integer()
    end

    if res >= 10000, do: number, else: res
  end

  defp parse(path) do
    path
    |> Aoc.Parser.read_file()
    |> String.split(" ", trim: true)
    |> Enum.map(&String.replace(&1, "[", ""))
    |> Enum.map(&String.replace(&1, "]", ""))
    |> Enum.map(fn
      "bksp" -> :bksp
      "oct" -> :oct
      "*" <> nb -> {:mul, String.to_integer(nb)}
      "/" <> nb -> {:div, String.to_integer(nb)}
      nb ->
        if String.contains?(nb, "->") do
          [a, b] = String.split(nb, "->")
          {:replace, a, b}
        else
          {:number, String.to_integer(nb)}
        end
    end)
  end
end
