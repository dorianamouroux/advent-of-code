defmodule Aoc.Day06 do
  @day "06"

  def part_1(path) do
    connections = parse(path)
    all_lights = all_ids(connections)
    borders = find_borders(connections)
    lights_to_check = MapSet.difference(all_lights, borders)

    connections
    |> find_center(lights_to_check, borders)
    |> IO.inspect(label: path)
  end

  # def part_2(path) do
  #   connections = parse(path)
  #   size = floor(:math.sqrt(map_size(connections)))
  #   corners = get_corners(connections)
  #   borders = find_borders(connections)

  #   map = Aoc.Map.new(size, size)

  #   distance_between(connections, borders, Enum.at(borders, 0), Enum.at(borders, 1))
  #   |> IO.inspect()

  #   # place_corner(map, borders)
  # end

  # defp get_corners(connections) do
  #   connections
  #   |> Enum.filter(fn {_id, connections} -> MapSet.size(connections) == 2 end)
  #   |> Enum.map(fn {id, _} -> id end)
  # end

  def main() do
    IO.inspect("part 1")
    part_1("inputs/day#{@day}_example.txt")
    part_1("inputs/day#{@day}_input.txt")

    # IO.inspect("part 2")
    # part_2("inputs/day#{@day}_example.txt")
    # part_2("inputs/day#{@day}_input.txt")
  end

  defp all_ids(connections) do
    connections
    |> Enum.map(fn {id, _} -> id end)
    |> MapSet.new()
  end

  defp find_borders(connections) do
    connections
    |> Enum.filter(fn {_id, connections} -> MapSet.size(connections) < 4 end)
    |> Enum.map(fn {id, _} -> id end)
    |> MapSet.new()
  end

  defp find_center(connections, lights_to_check, last_ring) do
    if MapSet.size(lights_to_check) == 1 do
      lights_to_check
      |> MapSet.to_list()
      |> hd()
    else
      last_ring = last_ring
      |> Enum.map(fn id ->
        connections
        |> Map.get(id)
        |> Enum.filter(fn id -> MapSet.member?(lights_to_check, id) end)
      end)
      |> List.flatten()
      |> MapSet.new()

      lights_to_check = MapSet.difference(lights_to_check, last_ring)
      find_center(connections, lights_to_check, last_ring)
    end
  end

  defp parse(path) do
    path
    |> Aoc.Parser.lines()
    |> Enum.map(fn line ->
      [light, wires] = String.split(line, "-", trim: true)

      {light, MapSet.new(String.split(wires, ",", trim: true))}
    end)
    |> Enum.reduce(%{}, fn {light, wires}, total ->
      total = Map.update(total, light, wires, &MapSet.union(&1, wires))

      Enum.reduce(wires, total, fn wire, total ->
        Map.update(total, wire, MapSet.new([light]), &MapSet.put(&1, light))
      end)
    end)
  end
end
