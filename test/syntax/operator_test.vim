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

function! Test_bang_in_identifier() abort
  call AssertSyntax('ex', ['hello!world'], 'elixirId', '!')
  call AssertSyntax('ex', ['registry = start_supervised!(KV.Registry)'], 'elixirId', '!')
  call AssertSyntax('ex', ['Map.fetch!(map, key)'], 'elixirId', '!')
endfunction

function! Test_bang_operators() abort
  call AssertSyntax('ex', ['value = !flag'], 'elixirOperator', '!')
  call AssertSyntax('ex', ['left!=right'], 'elixirOperator', '!=')
  call AssertSyntax('ex', ['left!==right'], 'elixirOperator', '!==')
endfunction

function! Test_bang_in_atoms_strings_and_comments() abort
  call AssertSyntax('ex', [':ok!'], 'elixirAtom', '!')
  call AssertSyntax('ex', ['status!: true'], 'elixirAtom', '!')
  call AssertSyntax('ex', ['"hello!world"'], 'elixirString', '!')
  call AssertSyntax('ex', ['# hello!world'], 'elixirComment', '!')
endfunction
