function! Test_without_defaults() abort
  let code =<< trim END
    defstruct [:name, :age]
  END
  call AssertSyntax('ex', code, 'elixirAtom', ':name')
endfunction

function! Test_with_defaults() abort
  let code =<< trim END
    defstruct name: "john", age: 27
  END
  call AssertSyntax('ex', code, 'elixirAtom', 'name:')
endfunction

function! Test_structs() abort
  let code =<< trim END
    %MyStruct{name: "one"}
  END
  call AssertSyntax('ex', code, 'elixirStructDelimiter', '%')
  call AssertSyntax('ex', code, 'elixirStruct', '%')
  call AssertSyntax('ex', code, 'elixirAlias', 'MyStruct')
  call AssertSyntax('ex', code, 'elixirStruct', 'MyStruct')
  call AssertSyntax('ex', code, 'elixirStructDelimiter', '{')
  call AssertSyntax('ex', code, 'elixirStruct', '{')
  call AssertSyntax('ex', code, 'elixirAtom', 'name:')
  call AssertSyntax('ex', code, 'elixirStruct', 'name:')
  call AssertSyntax('ex', code, 'elixirStructDelimiter', '}')
endfunction

function! Test_properly_closes_strings_in_structs() abort
  let code =<< trim END
    %MyStruct{url: "http://127.0.0.1:#{port}"} # anchor
    # this should not be a string still
  END
  call AssertSyntax('ex', code, 'elixirStruct', '{url')
  call AssertSyntax('ex', code, 'elixirStringDelimiter', '"http')
  call AssertSyntax('ex', code, 'elixirStruct', '"http')
  call AssertSyntax('ex', code, 'elixirInterpolationDelimiter', '#{')
  call AssertSyntax('ex', code, 'elixirStruct', '#{')
  call AssertSyntax('ex', code, 'elixirInterpolationDelimiter', '}"}')
  call AssertSyntax('ex', code, 'elixirStruct', '}"}')
  call AssertNoSyntax('ex', code, 'elixirStructDelimiter', '}"}')
  call AssertSyntax('ex', code, 'elixirStringDelimiter', '"}')
  call AssertSyntax('ex', code, 'elixirStruct', '"}')
  call AssertSyntax('ex', code, 'elixirStringDelimiter', '"}')
  call AssertSyntax('ex', code, 'elixirStruct', '"}')
  call AssertSyntax('ex', code, 'elixirStructDelimiter', '} #')
  call AssertSyntax('ex', code, 'elixirComment', '# this should not be a string still')
endfunction
