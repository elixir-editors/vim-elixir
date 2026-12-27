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

function! Test_sigil_closing_slash_does_not_continue_the_line() abort
  let code =<< trim END
    assert response =~ ~r/foo/
    assert response =~ "bar"
  END
  call AssertIndent('ex', code)
endfunction

function! Test_trailing_division_continues_the_line() abort
  let code =<< trim END
    total /
      count
  END
  call AssertIndent('ex', code)
endfunction

function! Test_opening_sigil_slash_keeps_the_continuation_indent() abort
  let code =<< trim END
    ~r/
      foo/
  END
  call AssertIndent('ex', code)
endfunction
