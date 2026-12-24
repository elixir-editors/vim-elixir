function! Test_default_argument() abort
  let code =<< trim END
    def foo(bar \\ :baz)
  END
  call AssertSyntax('ex', code, 'elixirOperator', '\')
  let code2 =<< trim END
    def foo(bar // :baz)
  END
  call AssertSyntax('ex', code2, 'elixirOperator', '\/')
endfunction

function! Test_in() abort
  let code =<< trim END
    'x' in ['x']
  END
  call AssertSyntax('ex', code, 'elixirOperator', 'in')
  let code2 =<< trim END
    :queue.in x, 5
  END
  call AssertNoSyntax('ex', code2, 'elixirOperator', 'in')
endfunction

function! Test_does_not_highlight_operators_inside_of_elixirids() abort
  let code =<< trim END
    incoming
  END
  call AssertNoSyntax('ex', code, 'elixirOperator', 'in')
endfunction
