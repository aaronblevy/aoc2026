defmodule Day02 do
  def next_waypoint(input, waypoint) do
    [before_waypoint, after_waypoint] = String.split(input, waypoint)

     distance =
      case String.length(before_waypoint) do
        0 -> 6
        distance -> distance
      end

    {distance, waypoint <> after_waypoint <> before_waypoint}
  end

  def find_distance(input) do
    {total_distance, _final_string} =
      String.graphemes(input)
      |> Enum.reduce({0, "roygbv"}, fn char, {total, current} ->
        {distance, next_input} = next_waypoint(current, char)
        {total + distance, next_input}
      end)
    total_distance
  end
end


input = File.read!("input.txt")
|> String.trim()
IO.puts(Day02.find_distance(input))
