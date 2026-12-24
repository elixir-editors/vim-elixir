function! Test_case_1() abort
  let code =<< trim END
    try do
    rescue
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    try do
    catch
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  let code =<< trim END
    try do
    after
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  let code =<< trim END
    test "it proceses the command" do
      out = "testfile"

      try do
        cmd = "thing #{@test_file} #{out}"
        {:ok, 0, _} = Thing.exec(cmd)
      after
        File.rm!(out)
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_5() abort
  let code =<< trim END
    try do
      foo()
    else
      value -> value
    end
  END
  call AssertIndent('ex', code)
endfunction
