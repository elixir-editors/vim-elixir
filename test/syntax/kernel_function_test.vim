function! Test_kernel_function_used_as_an_atom_key_in_a_keyword_list_outside_of_a_block() abort
  let code =<< trim END
    do
      plug Plug.Parsers, length: 400_000_000
    end
  END
  call AssertNoSyntax('ex', code, 'elixirKeyword', 'length')
endfunction

function! Test_kernel_function_used_as_an_atom_key_in_a_keyword_list_contained_in_a_block() abort
  let code =<< trim END
    plug Plug.Parsers, length: 400_000_000
  END
  call AssertNoSyntax('ex', code, 'elixirKeyword', 'length')
endfunction
