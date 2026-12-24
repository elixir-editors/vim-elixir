function! Test_case_1() abort
  let code =<< trim END
    cond do
      foo -> 1
      bar -> 2
    end
  END
  call AssertIndent('ex', code)
endfunction
