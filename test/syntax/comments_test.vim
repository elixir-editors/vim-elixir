function! Test_full_line_comment() abort
  let code =<< trim END
    # this is a comment
  END
  call AssertSyntax('ex', code, 'elixirComment', '#\ this\ is\ a\ comment')
endfunction

function! Test_end_line_comment() abort
  let code =<< trim END
    IO.puts "some text" # this is a comment
  END
  call AssertSyntax('ex', code, 'elixirComment', '#\ this\ is\ a\ comment')
endfunction

function! Test_after_arguments() abort
  let code =<< trim END
    def foo(<<
      0   :: 1,       # Foo
      1   :: size(1), # Bar
      # Blah
      baz :: 8,       # Baz
    >>), do: baz
  END
  call AssertSyntax('ex', code, 'elixirComment', '#\ Foo')
  call AssertSyntax('ex', code, 'elixirComment', '#\ Bar')
  call AssertSyntax('ex', code, 'elixirComment', '#\ Blah')
  call AssertSyntax('ex', code, 'elixirComment', '#\ Baz')
endfunction
