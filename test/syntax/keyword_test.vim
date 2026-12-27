function! Test_for_used_as_keyword() abort
  let code =<< trim END
    for v <- [1, 3, 3]
  END
  call AssertSyntax('ex', code, 'elixirKeyword', 'for')
endfunction

function! Test_case_used_as_keyword() abort
  let code =<< trim END
    case true do
  END
  call AssertSyntax('ex', code, 'elixirKeyword', 'case')
endfunction

function! Test_raise_used_as_keyword() abort
  let code =<< trim END
    raise "oops"
  END
  call AssertSyntax('ex', code, 'elixirKeyword', 'raise')
  let code2 =<< trim END
    raise ArgumentError, message: "invalid argument foo"
  END
  call AssertSyntax('ex', code2, 'elixirKeyword', 'raise')
endfunction

function! Test_unquote_in_defexception() abort
  let code =<< trim END
    quote do: defexception unquote(name)
  END
  call AssertSyntax('ex', code, 'elixirKeyword', 'unquote')
endfunction

function! Test_unquote_as_an_exception_field() abort
  let code =<< trim END
    defexception [:unquote, :reason]
  END
  call AssertSyntax('ex', code, 'elixirAtom', 'unquote')
  call AssertNoSyntax('ex', code, 'elixirKeyword', 'unquote')
endfunction

function! Test_unquote_as_an_exception_field_with_a_default() abort
  let code =<< trim END
    defexception unquote: nil
  END
  call AssertSyntax('ex', code, 'elixirAtom', 'unquote:')
  call AssertNoSyntax('ex', code, 'elixirKeyword', 'unquote')
endfunction
