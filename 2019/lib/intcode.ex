defmodule Aoc.Intcode do

  def parse_input(path) do
    path
    |> Aoc.Parser.lines()
    |> hd()
    |> String.split(",")
    |> Enum.map(&String.to_integer/1)
    |> Enum.with_index(fn value, index ->
      {index, value}
    end)
    |> Enum.into(%{})
  end

  def run(program) do
    program
    |> run_program()
    |> Map.get(0)
  end

  defp run_program(program) do
    program = Map.put(program, "_pointer", 0)
    Enum.reduce_while(0..999999, program, fn _, program ->
      i = Map.get(program, "_pointer")

      case rem(Map.get(program, i), 100) do
        1 -> {:cont, execute_add(program, i)}
        2 -> {:cont, execute_multiply(program, i)}
        3 -> {:cont, execute_input(program, i)}
        4 -> {:cont, execute_output(program, i)}
        5 -> {:cont, execute_jump_if_true(program, i)}
        6 -> {:cont, execute_jump_if_false(program, i)}
        7 -> {:cont, execute_less_than(program, i)}
        8 -> {:cont, execute_equals(program, i)}
        99 -> {:halt, program}
      end
    end)
  end

  defp execute_add(program, i) do
    [left, right] = get_parameters(program, i, 2)
    result = get_parameter(program, i + 3, :immediate)
    program
    |> Map.put(result, left + right)
    |> Map.put("_pointer", i + 4)
  end

  defp execute_multiply(program, i) do
    [left, right] = get_parameters(program, i, 2)
    result = get_parameter(program, i + 3, :immediate)
    program
    |> Map.put(result, left * right)
    |> Map.put("_pointer", i + 4)
  end

  defp execute_input(program, i) do
    result = get_parameter(program, i + 1, :immediate)
    value = IO.gets("Enter input: ") |> String.trim() |> String.to_integer()

    program
    |> Map.put(result, value)
    |> Map.put("_pointer", i + 2)
  end

  defp execute_output(program, i) do
    value = get_parameter(program, i + 1, :position)
    IO.puts(value)

    Map.put(program, "_pointer", i + 2)
  end

  defp execute_jump_if_true(program, i) do
    [value, target] = get_parameters(program, i, 2)
    if value != 0 do
      Map.put(program, "_pointer", target)
    else
      Map.put(program, "_pointer", i + 3)
    end
  end

  defp execute_jump_if_false(program, i) do
    [value, target] = get_parameters(program, i, 2)
    if value == 0 do
      Map.put(program, "_pointer", target)
    else
      Map.put(program, "_pointer", i + 3)
    end
  end

  defp execute_less_than(program, i) do
    [left, right] = get_parameters(program, i, 2)
    result = get_parameter(program, i + 3, :immediate)
    if left < right do
      Map.put(program, result, 1)
    else
      Map.put(program, result, 0)
    end
  end

  defp execute_equals(program, i) do
    [left, right] = get_parameters(program, i, 2)
    result = get_parameter(program, i + 3, :immediate)

    if left == right do
      Map.put(program, result, 1)
    else
      Map.put(program, result, 0)
    end
  end

  defp get_parameters(program, i, amount) do
    opcode = Map.get(program, i)
    Enum.map(1..amount, fn n ->
      mode = rem(round(opcode / :math.pow(10, n + 1)), 10)
      get_parameter(program, i + n, if(mode == 0, do: :position, else: :immediate))
    end)
  end

  defp get_parameter(program, i, mode) do
    case mode do
      :immediate -> Map.get(program, i)
      :position -> Map.get(program, Map.get(program, i))
    end
  end
end
