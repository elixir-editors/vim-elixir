function! Test_case_1() abort
  " mix format: skip (mix would join or remove lines)
  let code =<< trim END
    DrMock.mock(fn ->
      params = %{

      }
    end)
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    x = %{
      foo: :bar
    }

    y = :foo
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  let code =<< trim END
    x =
      %{foo: :bar}

    y = :foo
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  let code =<< trim END
    x = %{
      foo: :bar
    }

    y = :foo
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_5() abort
  let code =<< trim END
    test "test" do
      Mod.fun(fn ->
        map = %Mod.Map{
          id: "abc123",
          state: "processing",
          submod: %Mod.Submod{
            options: %{}
          }
        }
  END
  call AssertIndent('ex', code)
endfunction
