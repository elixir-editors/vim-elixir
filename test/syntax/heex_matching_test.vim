" https://github.com/elixir-editors/vim-elixir/issues/567

let s:code =<< trim END
  <div class="flex">
    <%= if @show do %>
      <button class="py-2">
        Comment
      </button>
    <% else %>
      <br />
    <% end %>
  </div>
END

function! Test_highlights_html_tags() abort
  call AssertSyntax('html.heex', s:code, 'htmlTagName', 'button')
  call AssertSyntax('html.heex', s:code, 'htmlArg', 'class')
endfunction

function! Test_jumps_between_html_tags() abort
  call AssertJump('html.heex', s:code, 'div', 9)
  call AssertJump('html.heex', s:code, 'button', 5)
endfunction

function! Test_jumps_between_elixir_do_else_and_end() abort
  call AssertJump('html.heex', s:code, 'do', 6)
  call AssertJump('html.heex', s:code, 'else', 8)
  call AssertJump('html.heex', s:code, 'end', 2)
endfunction
