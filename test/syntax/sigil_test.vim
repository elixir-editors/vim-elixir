function! Test_as_function_argument() abort
  let code =<< trim END
    def f(~s(")), do: true
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', '\~s(')
  call AssertSyntax('ex', code, 'elixirSigil', '"')
  let code2 =<< trim END
    def f(~s(')), do: true
  END
  call AssertSyntax('ex', code2, 'elixirSigil', '''')
  call AssertNoSyntax('ex', code, 'elixirSigilDelimiter', '"')
endfunction

function! Test_as_function_argument_multiline_content() abort
  let code =<< trim END
    f(
      ~S"""
      foo
      """,
      bar
    )
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', 'S"""')
  call AssertSyntax('ex', code, 'elixirSigil', 'foo')
endfunction

function! Test_upper_case_string() abort
  let code =<< trim END
    ~S(string)
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', 'S')
  call AssertSyntax('ex', code, 'elixirSigil', 'string')
endfunction

function! Test_upper_case_character_list() abort
  let code =<< trim END
    ~C(charlist)
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', 'C')
  call AssertSyntax('ex', code, 'elixirSigil', 'charlist')
endfunction

function! Test_upper_case_regular_expression() abort
  let code =<< trim END
    ~R(regex)
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', 'R')
  call AssertSyntax('ex', code, 'elixirSigil', 'regex')
endfunction

function! Test_upper_case_list_of_words() abort
  let code =<< trim END
    ~W(list of words)
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', 'W')
  call AssertSyntax('ex', code, 'elixirSigil', 'list')
endfunction

function! Test_upper_case_delimited_with_parenthesis() abort
  let code =<< trim END
    ~S(foo bar)
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', '(')
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', ')')
endfunction

function! Test_upper_case_delimited_with_braces() abort
  let code =<< trim END
    ~S{foo bar}
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', '{')
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', '}')
endfunction

function! Test_upper_case_delimited_with_brackets() abort
  let code =<< trim END
    ~S[foo bar]
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', '[')
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', ']')
endfunction

function! Test_upper_case_escapes_double_quotes_unless_only_preceded_by_whitespace() abort
  let code =<< trim END
    ~r"""
    foo """
    """
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', '^\s*\zs"""')
endfunction

function! Test_upper_case_escapes_single_quotes_unless_only_preceded_by_whitespace() abort
  let code =<< trim END
    ~r'''
    foo '''
    '''
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', '^\s*\zs''''''')
endfunction

function! Test_upper_case_without_escapes() abort
  let code =<< trim END
    ~S(foo \n bar)
  END
  call AssertNoSyntax('ex', code, 'elixirRegexEscape', '\')
endfunction

function! Test_upper_case_without_interpolation() abort
  let code =<< trim END
    ~S(foo #{bar})
  END
  call AssertNoSyntax('ex', code, 'elixirInterpolation', 'bar')
endfunction

function! Test_upper_case_without_escaped_parenthesis() abort
  let code =<< trim END
    ~S(\( )
  END
  call AssertNoSyntax('ex', code, 'elixirRegexEscapePunctuation', '( ')
endfunction

function! Test_upper_case_live_eex() abort
  let code =<< trim END
    ~L"""liveview template"""
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', '"""')
endfunction

function! Test_upper_case_surface_eex() abort
  let code =<< trim END
    ~H"""surface template"""
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', '"""')
endfunction

function! Test_upper_case_eex() abort
  let code =<< trim END
    ~E"""Phoenix.HTML template"""
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', '"""')
  let code2 =<< trim END
    ~e"""Phoenix.HTML template"""
  END
  call AssertSyntax('ex', code2, 'elixirSigilDelimiter', '"""')
endfunction

function! Test_lower_case_string() abort
  let code =<< trim END
    ~s(string)
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', 's')
  call AssertSyntax('ex', code, 'elixirSigil', 'string')
endfunction

function! Test_lower_case_character_list() abort
  let code =<< trim END
    ~c(charlist)
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', 'c')
  call AssertSyntax('ex', code, 'elixirSigil', 'charlist')
endfunction

function! Test_lower_case_regular_expression() abort
  let code =<< trim END
    ~r(regex)
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', 'r')
  call AssertSyntax('ex', code, 'elixirSigil', 'regex')
endfunction

function! Test_lower_case_list_of_words() abort
  let code =<< trim END
    ~w(list of words)
  END
  call AssertSyntax('ex', code, 'elixirSigilDelimiter', 'w')
  call AssertSyntax('ex', code, 'elixirSigil', 'list')
endfunction

function! Test_lower_case_with_escapes() abort
  let code =<< trim END
    ~s(foo \n bar)
  END
  call AssertSyntax('ex', code, 'elixirRegexEscapePunctuation', '\')
endfunction

function! Test_lower_case_with_interpolation() abort
  let code =<< trim END
    ~s(foo #{bar})
  END
  call AssertSyntax('ex', code, 'elixirInterpolation', 'bar')
endfunction

function! Test_lower_case_with_escaped_parenthesis() abort
  let code =<< trim END
    ~s(\( )
  END
  call AssertSyntax('ex', code, 'elixirRegexEscapePunctuation', '( ')
endfunction

function! Test_lower_case_interpolation_with_slashes() abort
  let code =<< trim END
    ~s/foo #{bar}/
  END
  call AssertSyntax('ex', code, 'elixirInterpolation', 'bar')
endfunction

function! Test_lower_case_escapes_with_slashes() abort
  let code =<< trim END
    ~s/foo \n bar/
  END
  call AssertSyntax('ex', code, 'elixirRegexEscapePunctuation', '\')
endfunction
