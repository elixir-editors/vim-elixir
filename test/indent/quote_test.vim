function! Test_case_1() abort
  let code =<< trim END
    defmacro foo do
      quote do
        unquote(foo)
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    defmacro foo do
      if 1 = 1 do
        quote do
          unquote(foo)
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction
