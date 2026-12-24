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
