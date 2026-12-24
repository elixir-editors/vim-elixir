function! Test_for_used_as_module_function() abort
  let code =<< trim END
    OverridesDefault.for
  END
  call AssertSyntax('ex', code, 'elixirId', 'for')
endfunction

function! Test_case_used_as_module_function() abort
  let code =<< trim END
    OverridesDefault.case
  END
  call AssertSyntax('ex', code, 'elixirId', 'case')
endfunction
