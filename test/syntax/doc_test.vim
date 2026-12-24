function! Test_string_doc_in_double_quotes() abort
  let code =<< trim END
    @doc "foo"
  END
  call AssertSyntax('ex', code, 'elixirDocString', 'foo')
  call AssertSyntax('ex', code, 'elixirDocStringDelimiter', '"')
endfunction

function! Test_string_doc_in_sigil_s() abort
  let code =<< trim END
    @doc ~S(foo)
  END
  call AssertSyntax('ex', code, 'elixirDocString', 'foo')
  call AssertSyntax('ex', code, 'elixirDocSigilDelimiter', 'S')
endfunction

function! Test_heredoc_doc_with_multiline_content() abort
  let code =<< trim END
    @callbackdoc """
    foo
    """
  END
  call AssertSyntax('ex', code, 'elixirVariable', 'doc')
  call AssertSyntax('ex', code, 'elixirDocString', 'foo')
  call AssertSyntax('ex', code, 'elixirDocStringDelimiter', '"""')
endfunction

function! Test_heredoc_doc_with_sigil_s_triple_double_quoted_multiline_content() abort
  let code =<< trim END
    @doc ~S"""
    foo
    """
  END
  call AssertSyntax('ex', code, 'elixirVariable', 'doc')
  call AssertSyntax('ex', code, 'elixirDocSigilDelimiter', 'S"""')
  call AssertSyntax('ex', code, 'elixirDocString', 'foo')
endfunction

function! Test_heredoc_doc_with_sigil_s_triple_double_quoted_multiline_content_with_parentheses() abort
  let code =<< trim END
    @doc(~S"""
    foo
    """)
  END
  call AssertSyntax('ex', code, 'elixirVariable', 'doc')
  call AssertSyntax('ex', code, 'elixirDocSigilDelimiter', 'S"""')
  call AssertSyntax('ex', code, 'elixirDocString', 'foo')
endfunction

function! Test_heredoc_doc_with_sigil_s_triple_single_quoted_multiline_content() abort
  let code =<< trim END
    @doc ~S'''
    foo
    '''
  END
  call AssertSyntax('ex', code, 'elixirVariable', 'doc')
  call AssertSyntax('ex', code, 'elixirDocSigilDelimiter', 'S''''''')
  call AssertSyntax('ex', code, 'elixirDocString', 'foo')
endfunction

function! Test_heredoc_doc_with_sigil_s_triple_single_quoted_multiline_content_with_parentheses() abort
  let code =<< trim END
    @doc(~S'''
    foo
    ''')
  END
  call AssertSyntax('ex', code, 'elixirVariable', 'doc')
  call AssertSyntax('ex', code, 'elixirDocSigilDelimiter', 'S''''''')
  call AssertSyntax('ex', code, 'elixirDocString', 'foo')
endfunction

function! Test_heredoc_doc_with_triple_single_quoted_multiline_content_is_not_a_doc_string() abort
  let code =<< trim END
    @doc '''
    foo
    '''
  END
  call AssertNoSyntax('ex', code, 'elixirDocString', 'foo')
endfunction

function! Test_heredoc_doc_with_multiline_escaped() abort
  let code =<< trim END
    @doc """
    foo
    ```
    @xxx \"""
    bar
    \"""
    ```
    baz
    """
  END
  call AssertSyntax('ex', code, 'elixirDocString', 'foo')
  call AssertSyntax('ex', code, 'elixirDocString', 'bar')
  call AssertSyntax('ex', code, 'elixirDocString', 'baz')
endfunction

function! Test_heredoc_doc_skip_interpolation() abort
  let code =<< trim END
    @doc """
    foo #{bar}
    """
  END
  call AssertSyntax('ex', code, 'elixirDocString', 'foo')
  call AssertSyntax('ex', code, 'elixirDocStringDelimiter', '"""')
  call AssertSyntax('ex', code, 'elixirInterpolation', 'bar')
endfunction

function! Test_heredoc_doc_with_doctest() abort
  let code =<< trim END
    @doc """
    doctest

        iex> Enum.map [1, 2, 3], fn(x) ->
        ...>   x * 2
        ...> end
        [2, 4, 6]

    """
  END
  call AssertSyntax('ex', code, 'elixirDocString', 'doctest')
  call AssertSyntax('ex', code, 'elixirDocTest', 'map')
  call AssertSyntax('ex', code, 'elixirDocTest', 'x \* 2')
  call AssertSyntax('ex', code, 'elixirDocTest', '2, 4, 6')
endfunction

function! Test_heredoc_doctest_without_newline_after_with_heredoc() abort
  let code =<< trim END
    @doc """
    doctest

        iex> 1 + 2
        3
    """
    def some_fun(x), do: x
  END
  call AssertSyntax('ex', code, 'elixirDocString', 'doctest')
  call AssertSyntax('ex', code, 'elixirDocTest', '1 + 2')
  call AssertSyntax('ex', code, 'elixirDefine', 'def')
endfunction

function! Test_heredoc_doctest_without_newline_after_with_double_quote() abort
  let code =<< trim END
    @doc "
    doctest

        iex> \"bob\"
        \"bob\"
    "
    def some_fun(x), do: x
  END
  call AssertSyntax('ex', code, 'elixirDocString', 'doctest')
  call AssertSyntax('ex', code, 'elixirDocTest', 'bob')
  call AssertSyntax('ex', code, 'elixirDefine', 'def')
endfunction

function! Test_heredoc_doctest_without_newline_after_with_sigil_s() abort
  let code =<< trim END
    @doc ~S(
    doctest

        iex> to_string("bob"\)
        "bob"
    )
    def some_fun(x), do: x
  END
  call AssertSyntax('ex', code, 'elixirDocString', 'doctest')
  call AssertSyntax('ex', code, 'elixirDocTest', 'bob')
  call AssertSyntax('ex', code, 'elixirDefine', 'def')
endfunction

function! Test_heredoc_doctest_without_newline_after_with_sigil_s_2() abort
  let code =<< trim END
    @doc ~s(
    doctest

        iex> to_string("bob"\)
        "bob"
    )
    def some_fun(x), do: x
  END
  call AssertSyntax('ex', code, 'elixirDocString', 'doctest')
  call AssertSyntax('ex', code, 'elixirDocTest', 'bob')
  call AssertSyntax('ex', code, 'elixirDefine', 'def')
endfunction

function! Test_heredoc_doc_with_inline_code() abort
  let code =<< trim END
    @doc """
    doctest with inline code `List.wrap([])`
    """
  END
  call AssertSyntax('ex', code, 'elixirDocString', 'doctest')
  call AssertSyntax('ex', code, 'elixirDocString', 'wrap')
endfunction

function! Test_heredoc_use_markdown_for_docs_doc_with_inline_code() abort
  let g:elixir_use_markdown_for_docs = 1
  let code =<< trim END
    @doc """
    doc with inline code `List.wrap([])`
    """
  END
  call AssertSyntax('ex', code, 'elixirDocString', 'inline')
  call AssertSyntax('ex', code, 'markdownCode', 'wrap')
  let g:elixir_use_markdown_for_docs = 0
endfunction
