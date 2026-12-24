function! Test_doesnt_treat_underscored_functions_like_unsued_variables() abort
  let code =<< trim END
    defp derive(protocol, for, struct, opts, env) do
      # ... code ...
      __ensure_defimpl__(protocol, for, env)
  END
  call AssertSyntax('ex', code, 'elixirId', '__ensure_defimpl__')
  call AssertNoSyntax('ex', code, 'elixirUnusedVariable', '__ensure_defimpl__')
endfunction
