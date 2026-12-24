function! Test_case_1() abort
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

function! Test_case_2() abort
  let code =<< trim END
    test "test" do
      Mod.fun(fn ->
        map = %Mod.Map{
          id: "abc123",
          fun: fn ->
            IO.inspect(:hello)

            IO.inspect(%{
              this_is: :a_map
            })
          end,
          submod: %Mod.Submod{
            options: %{}
          }
        }
  END
  call AssertIndent('ex', code)
endfunction
