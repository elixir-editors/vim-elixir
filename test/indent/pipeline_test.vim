function! Test_case_1() abort
  let code =<< trim END
    "a,b,c,d"
    |> String.split(",")
    |> Enum.reverse()
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    [h | t] =
      "a,b,c,d"
      |> String.split(",")
      |> Enum.reverse()
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  let code =<< trim END
    def test do
      [h | t] =
        "a,b,c,d"
        |> String.split(",")
        |> Enum.reverse()

      {:ok, h}
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  let code =<< trim END
    def test do
      my_post =
        Post
        |> where([p], p.id == 10)
        |> where([p], u.user_id == 1)
        |> select([p], p)
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_5() abort
  let code =<< trim END
    def test do
      "a,b,c,d"
      |> String.split(",")
      |> Enum.first()
      |> case do
        "a" -> "A"
        _ -> "Z"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_6() abort
  let code =<< trim END
    defrecord RECORD, field_a: nil, field_b: nil

    rec =
      RECORD.new()
      |> IO.inspect()
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_7() abort
  let code =<< trim END
    defmodule MyMod do
      def export_info(users) do
        {:ok, infos} =
          users
          |> Enum.map(fn u -> do_something(u) end)
          |> Enum.map(fn u ->
            do_even_more(u)
          end)
          |> finall_thing

        infos
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_8() abort
  " mix format: skip (not valid Elixir, even once completed)
  let code =<< trim END
    def build_command(input, output) do
      "embedded=here"
      |>
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_9() abort
  " mix format: skip (not valid Elixir, even once completed)
  let code =<< trim END
    def build_command(input, output) do
      'embedded=here'
      |>
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_10() abort
  " mix format: skip (not valid Elixir, even once completed)
  let code =<< trim END
    def build_command(input, output) do
      %{:hello => :world}
      |>
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_11() abort
  let code =<< trim END
    def build_command(input, output) do
      true <=
        false
        |> IO.inspect()
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_12() abort
  let code =<< trim END
    def build_command(input, output) do
      true >=
        false
        |> IO.inspect()
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_13() abort
  let code =<< trim END
    def build_command(input, output) do
      true ==
        false
        |> IO.inspect()
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_14() abort
  let code =<< trim END
    def build_command(input, output) do
      true !=
        false
        |> IO.inspect()
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_15() abort
  let code =<< trim END
    def build_command(input, output) do
      true ===
        false
        |> IO.inspect()
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_16() abort
  let code =<< trim END
    def build_command(input, output) do
      true !==
        false
        |> IO.inspect()
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_17() abort
  let code =<< trim END
    def build_command(input, output) do
      true =~
        false
        |> IO.inspect()
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_18() abort
  let code =<< trim END
    upcased_names =
      names
      |> Enum.map(fn name ->
        String.upcase(name)
      end)

    IO.inspect(names)
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_19() abort
  let code =<< trim END
    upcased_names =
      names
      |> Enum.map(fn name ->
        String.upcase(name)
      end)

    IO.inspect(names)
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_20() abort
  " mix format: skip (mix would join or remove lines)
  let code =<< trim END
    upcased_names = names
                    |> Enum.map(fn name ->
                      String.upcase(name)
                    end)

                    |> do_stuff
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_21() abort
  let code =<< trim END
    def hello do
      do_something
      |> Pipe.to_me()

      {:ok}
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_22() abort
  let code =<< trim END
    defmodule MyModule do
      def do_stuff do
        name =
          "Dr. Zaius"
          |> determine_name

        hello
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_pipe_after_a_string_containing_equals() abort
  let code =<< trim END
    def f do
      log("#{key}=#{value}")
      |> g()
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_line_after_a_very_long_pipeline() abort
  let code = ['x'] + repeat(['|> g()'], 110) + ['y = 1']
  call AssertIndent('ex', code)
endfunction
