function! Test_colorize_only_module_alias() abort
  let code =<< trim END
    Enum.empty?(...)
  END
  call AssertSyntax('ex', code, 'elixirAlias', 'Enum')
  call AssertSyntax('ex', code, 'elixirOperator', '\.')
  call AssertSyntax('ex', code, 'elixirId', 'empty?')
endfunction

function! Test_colorize_the_module_alias_even_if_it_starts_with() abort
  let code =<< trim END
    !Enum.empty?(...)
  END
  call AssertSyntax('ex', code, 'elixirAlias', 'Enum')
endfunction

function! Test_does_not_colorize_the_preceding_in_an_alias() abort
  let code =<< trim END
    !Enum.empty?(...)
  END
  call AssertNoSyntax('ex', code, 'elixirAlias', '!')
endfunction

function! Test_does_not_colorize_words_starting_with_lowercase_letters() abort
  let code =<< trim END
    aEnum.empty?(...)
  END
  call AssertNoSyntax('ex', code, 'elixirAlias', 'aEnum')
endfunction

function! Test_colorizes_numbers_in_aliases() abort
  let code =<< trim END
    S3Manager
  END
  call AssertSyntax('ex', code, 'elixirAlias', 'S')
  call AssertSyntax('ex', code, 'elixirAlias', '3')
  call AssertSyntax('ex', code, 'elixirAlias', 'Manager')
endfunction

function! Test_colorize_dots_in_module_alias() abort
  let code =<< trim END
    Foo.Bar.Baz.fun(...)
  END
  call AssertSyntax('ex', code, 'elixirAlias', 'Foo')
  call AssertSyntax('ex', code, 'elixirAlias', '\.\(Bar\)\@=')
  call AssertSyntax('ex', code, 'elixirAlias', 'Bar')
  call AssertSyntax('ex', code, 'elixirAlias', '\.\(Baz\)\@=')
  call AssertSyntax('ex', code, 'elixirAlias', 'Baz')
  call AssertSyntax('ex', code, 'elixirOperator', '\.\(fun\)\@=')
  call AssertSyntax('ex', code, 'elixirId', 'fun')
endfunction
