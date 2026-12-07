defmodule Aoc.Day07 do
  @day "07"

  def part_1(path) do
    path
    |> parse()
    |> solve()
    |> get_pos("SHOVEL")
    |> IO.inspect(label: path)
  end

  def part_2(path) do
    path
    |> parse()
    |> solve()
    |> Map.get("D")
    |> IO.inspect(label: path)
  end

  def main() do
    IO.inspect("part 1")
    part_1("inputs/day#{@day}_example.txt")
    part_1("inputs/day#{@day}_input.txt")

    IO.inspect("part 2")
    part_2("inputs/day#{@day}_input.txt")
  end

  defp solve(instructions) do
    new_instructions = solve_one_round(instructions)

    if new_instructions == instructions do
      new_instructions
    else
      solve(new_instructions)
    end
  end

  defp solve_one_round(instructions) do
    Enum.reduce(instructions, instructions, fn {key, instruction}, instructions ->
      case instruction do
        {:at, _, _} -> instructions
        {:from, letter, from_x, from_y} ->
          case get_pos(instructions, letter) do
            nil -> instructions
            {x, y} -> Map.put(instructions, key, {:at, from_x + x, from_y + y})
          end
        {:between, a, b} ->
          pos_a = get_pos(instructions, a)
          pos_b = get_pos(instructions, b)

          case {pos_a, pos_b} do
            {{x_a, y_a}, {x_b, y_b}} ->
              x = floor((x_a + x_b) / 2)
              y = floor((y_a + y_b) / 2)
              Map.put(instructions, key, {:at, x, y})
              _ -> instructions
          end
      end
    end)
  end

  defp get_pos(instructions, letter) do
    case Map.get(instructions, letter) do
        {:at, x, y} -> {x, y}
        _ -> nil
    end
  end

  defp parse(path) do
    path
    |> Aoc.Parser.lines()
    |> Enum.map(fn line ->
      [letter, position] = String.split(line, " is ", trim: true)

      value = cond do
        String.contains?(position, "at") ->
          position = String.replace(position, "at ", "")
          [x, y] = String.split(position, ",", trim: true)
          {:at, String.to_integer(x), String.to_integer(y)}

        String.contains?(position, "between") ->
          position = String.replace(position, "between ", "")
          [left, right] = String.split(position, " and ", trim: true)
          {:between, left, right}

        String.contains?(position, "from") ->
          [coords, letter] = String.split(position, " from ", trim: true)
          [x, y] = String.split(coords, ",", trim: true)
          {:from, letter, String.to_integer(x), String.to_integer(y)}
      end

      {letter, value}
    end)
    |> Map.new()
  end
end
