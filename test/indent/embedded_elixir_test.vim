function! Test_anonymous_function() abort
  let code =<< trim END
    <%= form_for @changeset, user_path(@conn, :create), fn f -> %>
      It is obviously true
    <% end %>
  END
  call AssertReindent('eex', code)
endfunction

function! Test_if_do_end() abort
  let code =<< trim END
    <%= if true do %>
      It is obviously true
    <% end %>
  END
  call AssertReindent('eex', code)
endfunction

function! Test_if_do_else_end() abort
  let code =<< trim END
    <%= if true do %>
      It is obviously true
    <% else %>
      This will never appear
    <% end %>
  END
  call AssertReindent('eex', code)
endfunction
