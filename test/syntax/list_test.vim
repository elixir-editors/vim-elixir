function! Test_should_properly_handle_inside() abort
  let code =<< trim END
    '"\\'
    var = 1
  END
  call AssertSyntax('ex', code, 'elixirId', 'var')
  call AssertNoSyntax('ex', code, 'elixirString', 'var')
endfunction

function! Test_recognizes_lists() abort
  let code =<< trim END
    [
      :hello,
      :world
    ]
  END
  call AssertSyntax('ex', code, 'elixirListDelimiter', '[')
  call AssertSyntax('ex', code, 'elixirList', ':hello')
  call AssertSyntax('ex', code, 'elixirListDelimiter', ']')
endfunction

function! Test_recognizes_lists_inside_functions() abort
  let code =<< trim END
    def hello_world do
      [
        :hello,
        :world
      ]
    end
  END
  call AssertSyntax('ex', code, 'elixirListDelimiter', '[')
  call AssertSyntax('ex', code, 'elixirList', ':hello')
  call AssertSyntax('ex', code, 'elixirListDelimiter', ']')
endfunction
