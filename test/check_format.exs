# Fails if the code in an indentation test differs from what `mix format` makes
# of it. Partial code, as typed mid-edit, is completed with closing lines first.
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

failures =
  Enum.reject(files, fn file ->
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
        false

      {added, formatted} ->
        lines = String.split(formatted, "\n")
        kept = Enum.take(lines, length(lines) - length(added))
        ok? = kept |> Enum.join("\n") |> String.trim() == code
        unless ok?, do: IO.puts("--- #{Path.basename(file, ".ex")}: mix format gives\n#{formatted}\n")
        ok?
    end
  end)

IO.puts("#{length(files)} checked, #{length(failures)} differ from mix format")
if files == [] or failures != [], do: System.halt(1)
