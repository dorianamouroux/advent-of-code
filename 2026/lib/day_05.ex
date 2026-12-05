defmodule Aoc.Day05 do
  @day "05"
  use Memoize

  def part_1(path) do
    instructions = parse(path)

    1..3
    |> Enum.map(&compute_for_n_presses(instructions, &1))
    |> List.flatten()
    |> MapSet.new()
    |> Enum.sum()
    |> IO.inspect(label: path)
  end

  def part_2(path) do
    instructions = parse(path)

    Enum.reduce_while(1..100, MapSet.new([0]), fn _i, all_numbers ->
      new_all_numbers = all_numbers
      |> Enum.map(fn number ->
        Enum.map(instructions, fn instruction ->  execute(number, instruction) end)
      end)
      |> List.flatten()
      |> MapSet.new()

      new_set = MapSet.union(new_all_numbers, all_numbers)

      if MapSet.size(new_set) == MapSet.size(all_numbers) do
        {:halt, Enum.sum(new_set)}
      else
        {:cont, new_set}
      end
    end)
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

  defp compute_for_n_presses(instructions, presses) do
    instructions
    |> List.duplicate(presses)
    |> List.flatten()
    |> Combination.combine(presses)
    |> Enum.map(fn combination ->
      combination
      |> Combination.permutate()
      |> Enum.map(& execute_instructions(0, &1))
    end)
    |> List.flatten()
  end

  defmemo execute_instructions(number, []), do: number
  defmemo execute_instructions(number, [instruction | rest]) do
      new_number = execute(number, instruction)
      if new_number == number do
        number
      else
        execute_instructions(new_number, rest)
      end
  end

  defmemo execute(number, instruction) do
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
