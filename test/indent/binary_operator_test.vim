function! Test_case_1() abort
  let code =<< trim END
    word =
      "h" <>
        "e" <>
        "l" <>
        "l" <>
        "o"

    IO.puts(word)
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    def hello do
      expected =
        "hello" <>
          "world"

      IO.puts(expected)
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  let code =<< trim END
    def hello do
      expected =
        "hello" <>
          "world"

      IO.puts(expected)
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  let code =<< trim END
    alias Rumbl.Repo
    alias Rumbl.Category

    for category <- ~w(Action Drama Romance Comedy Sci-fi) do
      Repo.get_by(Category, name: category) ||
        Repo.insert!(%Category{name: category})
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_5() abort
  let code =<< trim END
    data = [
      "blah",
      # *
      "blah2",
      "blah3"
    ]
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_6() abort
  let code =<< trim END
    data = [
      "blah",
      # +
      "blah2",
      "blah3"
    ]
  END
  call AssertIndent('ex', code)
endfunction
