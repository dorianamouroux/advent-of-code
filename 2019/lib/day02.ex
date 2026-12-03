defmodule Aoc.Day02 do
  @day "02"

  def part_1(path) do
    path
    |> Aoc.Intcode.parse_input()
    |> run_with_noun_and_verb(12, 2)
    |> IO.inspect(label: path)
  end

  def part_2(path) do
    program = Aoc.Intcode.parse_input(path)

    [noun, verb] = 1..100
    |> Combination.combine(2)
    |> Enum.find(fn [noun, verb] ->
      run_with_noun_and_verb(program, noun, verb) == 19690720
    end)

    IO.inspect(noun * 100 + verb, label: path)
  end

  defp run_with_noun_and_verb(program, noun, verb) do
    program
    |> Map.put(1, noun)
    |> Map.put(2, verb)
    |> Aoc.Intcode.run()
  end

  def main() do
    IO.inspect("part 1")
    part_1("inputs/day#{@day}_input.txt")

    IO.inspect("part 2")
    part_2("inputs/day#{@day}_input.txt")
  end
end
