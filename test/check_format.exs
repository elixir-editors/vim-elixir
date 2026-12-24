# Fails if an indentation test indents code differently from `mix format`.
# Partial code, as typed mid-edit, is completed with closing lines first. Where
# `mix format` changes more than indentation, such as adding parentheses or
# joining lines, its result says nothing about the test and is not compared.
[dir] = System.argv()

format = fn code ->
  try do
    {:ok, IO.iodata_to_binary(Code.format_string!(code))}
  rescue
    _ -> :error
  end
end

closers = ["end", "}", "]", ")", "end)"]

endings =
  [[]]
  |> Stream.iterate(fn endings -> for e <- endings, c <- closers, do: e ++ [c] end)
  |> Enum.take(5)
  |> Enum.concat()
  |> Enum.flat_map(&[&1, ["nil" | &1]])

files = Path.wildcard(dir <> "/*.ex")

text = fn lines -> Enum.map(lines, &String.trim/1) end

check = fn file ->
  code = file |> File.read!() |> String.trim()

  result =
    Enum.find_value(endings, fn added ->
      case format.(Enum.join([code | added], "\n")) do
        {:ok, formatted} -> {added, formatted}
        :error -> nil
      end
    end)

  case result do
    nil ->
      :not_compared

    {added, formatted} ->
      lines = String.split(formatted, "\n", trim: false)
      lines = if List.last(lines) == "", do: Enum.drop(lines, -1), else: lines
      kept = Enum.take(lines, length(lines) - length(added))
      expected = String.split(code, "\n")

      cond do
        text.(kept) != text.(expected) ->
          :not_compared

        # Only trailing whitespace may differ here
        Enum.map(kept, &String.trim_trailing/1) == Enum.map(expected, &String.trim_trailing/1) ->
          :same

        true ->
          IO.puts("--- #{Path.basename(file, ".ex")}: mix format gives\n#{formatted}\n")
          :differs
      end
  end
end

counts = Enum.frequencies_by(files, check)
same = Map.get(counts, :same, 0)
differs = Map.get(counts, :differs, 0)
not_compared = Map.get(counts, :not_compared, 0)

IO.puts("#{same + differs} compared, #{differs} indented differently, #{not_compared} not comparable")
if same == 0 or differs > 0, do: System.halt(1)
