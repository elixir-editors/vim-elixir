function! Test_private_record_symbol() abort
  let code =<< trim END
    defrecordp :user, name: "José", age: 25
  END
  call AssertSyntax('ex', code, 'elixirAtom', ':user')
endfunction
