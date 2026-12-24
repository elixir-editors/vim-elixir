function! Test_is_recognized_as_an_atom() abort
  let code =<< trim END
    case pattern do
      :* -> :ok
      _ -> :error
    end
  END
  call AssertSyntax('ex', code, 'elixirAtom', '\*')
endfunction
