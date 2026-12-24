function! Test_defines_defguard_keyword_as_elixirguard() abort
  let code =<< trim END
    defguard some_guard(x) when is_integer(x)
  END
  call AssertSyntax('ex', code, 'elixirGuard', 'defguard')
endfunction

function! Test_defines_defguardp_keyword_as_elixirprivateguard() abort
  let code =<< trim END
    defguardp some_private_guard(x) when is_integer(x)
  END
  call AssertSyntax('ex', code, 'elixirPrivateGuard', 'defguardp')
endfunction
