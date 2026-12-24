function! Test_case_1() abort
  let code =<< trim END
    if foo do
      bar
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    if foo do
      bar
    else
      baz
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  let code =<< trim END
    def test do
      "else"
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  let code =<< trim END
    if true do
    else
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_5() abort
  " mix format: skip (not valid Elixir)
  let code =<< trim END
    def exec(command, progress_func \ fn(_, state) -> state end, key \ nil, output \ nil) do
      if key do
        with_cache(key, output, fn -> do_exec(command, progress_func) end)
      else
        do_exec(command, progress_func)
      end
    end
  END
  call AssertIndent('ex', code)
endfunction
