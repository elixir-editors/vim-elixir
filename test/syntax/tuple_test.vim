function! Test_tuples() abort
  let code =<< trim END
    {:name, "one"}
  END
  call AssertSyntax('ex', code, 'elixirTupleDelimiter', '{')
  call AssertSyntax('ex', code, 'elixirTuple', '{')
  call AssertSyntax('ex', code, 'elixirAtom', ':name')
  call AssertSyntax('ex', code, 'elixirTuple', ':name')
  call AssertSyntax('ex', code, 'elixirTupleDelimiter', '}')
endfunction
