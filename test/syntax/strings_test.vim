function! Test_binary_double_quoted_string() abort
  let code =<< trim END
    foo "test"
  END
  call AssertSyntax('ex', code, 'elixirString', 'test')
endfunction

function! Test_binary_double_quoted_string_with_escaped_quote() abort
  let code =<< trim END
    "this \"test is all one string"
  END
  call AssertSyntax('ex', code, 'elixirString', 'test')
endfunction

function! Test_binary_charlist_with_escaped_quote() abort
  let code =<< END
        'this \'test is all one charlist'
END
  call AssertSyntax('ex', code, 'elixirCharList', 'test')
endfunction

function! Test_binary_interpolation_in_string() abort
  let code =<< trim END
    do_something "foo #{test}"
  END
  call AssertSyntax('ex', code, 'elixirInterpolation', 'test')
endfunction

function! Test_heredoc_heredoc_must_be_string() abort
  let code =<< trim END
    def function do
      """
      foo "test"
      """
    end
  END
  call AssertSyntax('ex', code, 'elixirString', 'foo')
  call AssertSyntax('ex', code, 'elixirString', 'test')
endfunction

function! Test_heredoc_interpolation_in_string_in_heredoc() abort
  let code =<< trim END
    def function do
      """
      foo "#{test}"
      """
    end
  END
  call AssertSyntax('ex', code, 'elixirInterpolation', '#{')
endfunction

function! Test_heredoc_interpolation_in_heredoc() abort
  let code =<< trim END
    def function do
      """
      foo #{test}
      """
    end
  END
  call AssertSyntax('ex', code, 'elixirInterpolation', '#{')
endfunction

function! Test_heredoc_correctly_terminates_heredocs_with_no_spaces_at_the_start_of_the_line() abort
  let code =<< trim END
    """
    foo
    """
    :bar
  END
  call AssertSyntax('ex', code, 'elixirAtom', ':bar')
  let code2 =<< trim END
    '''
    foo
    '''
    :bar
  END
  call AssertSyntax('ex', code2, 'elixirAtom', ':bar')
endfunction

function! Test_heredoc_interpolation_with_a_tuple() abort
  let code =<< trim END
    "Failed sending tasks #{inspect {:unexpected_status_code, s}}"
  END
  call AssertNoSyntax('ex', code, 'elixirInterpolationDelimiter', '}}"$')
  call AssertSyntax('ex', code, 'elixirInterpolationDelimiter', '}"$')
endfunction

function! Test_heredoc_interpolation_with_a_tuple_2() abort
  let code =<< trim END
    "Failed sending tasks #{inspect %{unexpected_status_code: s}}"
  END
  call AssertNoSyntax('ex', code, 'elixirInterpolationDelimiter', '}}"$')
  call AssertSyntax('ex', code, 'elixirInterpolationDelimiter', '}"$')
endfunction

function! Test_heredoc_interpolation_with_a_struct() abort
  let code =<< trim END
    "Failed sending tasks #{inspect %ResponseStruct{unexpected_status_code: s}}"
  END
  call AssertNoSyntax('ex', code, 'elixirInterpolationDelimiter', '}}"$')
  call AssertSyntax('ex', code, 'elixirInterpolationDelimiter', '}"$')
endfunction

function! Test_heredoc_strings_with_embedded_braces() abort
  let code =<< trim END
    x = [
      {:text, "asd {"},
      {:text, "qwe"},
    ]
  END
  call AssertSyntax('ex', code, 'elixirString', '{"}')
endfunction
