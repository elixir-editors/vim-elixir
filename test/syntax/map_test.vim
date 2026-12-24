function! Test_maps() abort
  let code =<< trim END
    %{name: "one"}
  END
  call AssertSyntax('ex', code, 'elixirMapDelimiter', '%')
  call AssertSyntax('ex', code, 'elixirMapDelimiter', '{')
  call AssertSyntax('ex', code, 'elixirAtom', 'name:')
  call AssertSyntax('ex', code, 'elixirMap', 'name:')
  call AssertSyntax('ex', code, 'elixirMapDelimiter', '}')
endfunction
