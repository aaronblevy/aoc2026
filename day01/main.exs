defmodule Day01 do
    def part1(input) do
        topN(input, :desc)
    end

    def part2(input) do
        topN(input, :asc)
    end

    def topN(input, sort) do
        Enum.frequencies(input)
        |> Enum.sort_by(&elem(&1, 1), sort)
        |> Enum.take(3)
        |> Enum.product_by(&elem(&1, 0))
        |> IO.puts()
    end

    def parse() do

    end
end

input = File.read!("input.txt")
        |> String.split("\n")
        |> Enum.map(&String.to_integer(&1))

Day01.part1(input)
Day01.part2(input)
