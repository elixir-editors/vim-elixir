function! Test_elixir() abort
  let code =<< trim END
    <%= if true do %>
  END
  call AssertSyntax('eex', code, 'elixirKeyword', 'if')
  call AssertSyntax('eex', code, 'elixirBoolean', 'true')
endfunction

function! Test_expression() abort
  let code =<< trim END
    <%= if true do %>
  END
  call AssertSyntax('eex', code, 'eelixirExpression', 'if')
  let code2 =<< trim END
    <% end %>
  END
  call AssertSyntax('eex', code2, 'eelixirExpression', 'end')
endfunction

" https://github.com/elixir-editors/vim-elixir/issues/322
function! Test_end_in_a_separate_tag() abort
  let code =<< trim END
    <div>
      <% if @works do %>
      <% end %>
    </div>
  END
  call AssertSyntax('html.eex', code, 'elixirKeyword', 'end')
  call AssertSyntax('leex', code, 'elixirKeyword', 'end')
  call AssertSyntax('heex', code, 'elixirKeyword', 'end')
  call AssertSyntax('eex', ['<% :end %>'], 'elixirAtom', 'end')
  call AssertSyntax('eex', ['<%= if true do :ok end %>'], 'elixirBlockDefinition', 'end')
endfunction

function! Test_quote() abort
  let code =<< trim END
    <%% def f %>
  END
  call AssertSyntax('eex', code, 'eelixirQuote', 'def')
endfunction

function! Test_comment() abort
  let code =<< trim END
    <%# foo bar baz %>
  END
  call AssertSyntax('eex', code, 'eelixirComment', 'foo')
endfunction

function! Test_delimiters() abort
  let code =<< trim END
    <% end %>
  END
  call AssertSyntax('eex', code, 'eelixirDelimiter', '<%')
  call AssertSyntax('eex', code, 'eelixirDelimiter', '%>')
endfunction

function! Test_elixir_2() abort
  let code =<< trim END
    <%= if true do %>
  END
  call AssertSyntax('leex', code, 'elixirKeyword', 'if')
  call AssertSyntax('leex', code, 'elixirBoolean', 'true')
endfunction

function! Test_expression_2() abort
  let code =<< trim END
    <%= if true do %>
  END
  call AssertSyntax('leex', code, 'eelixirExpression', 'if')
  let code2 =<< trim END
    <% end %>
  END
  call AssertSyntax('leex', code2, 'eelixirExpression', 'end')
endfunction

function! Test_quote_2() abort
  let code =<< trim END
    <%% def f %>
  END
  call AssertSyntax('leex', code, 'eelixirQuote', 'def')
endfunction

function! Test_comment_2() abort
  let code =<< trim END
    <%# foo bar baz %>
  END
  call AssertSyntax('leex', code, 'eelixirComment', 'foo')
endfunction

function! Test_delimiters_2() abort
  let code =<< trim END
    <% end %>
  END
  call AssertSyntax('leex', code, 'eelixirDelimiter', '<%')
  call AssertSyntax('leex', code, 'eelixirDelimiter', '%>')
endfunction

function! Test_elixir_3() abort
  let code =<< trim END
    <%= if true do %>
  END
  call AssertSyntax('heex', code, 'elixirKeyword', 'if')
  let code2 =<< trim END
    <p>{@foo}</p>
  END
  call AssertSyntax('heex', code2, 'elixirVariable', 'foo')
endfunction

function! Test_comment_3() abort
  let code =<< trim END
    <%!-- foo bar baz --%>
  END
  call AssertSyntax('heex', code, 'eelixirComment', 'foo')
endfunction

function! Test_elixir_4() abort
  let code =<< trim END
    {{ @foo }}
  END
  call AssertSyntax('sface', code, 'elixirVariable', 'foo')
  call AssertSyntax('sface', code, 'surfaceDelimiter', '{{')
  call AssertSyntax('sface', code, 'surfaceDelimiter', '}}')
endfunction
