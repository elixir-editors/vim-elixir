function! Test_case_1() abort
  " mix format: skip (mix would join or remove lines)
  let code =<< trim END
    defmodule DeadboltTest do
      use ExUnit.Case
      doctest Deadbolt

      hello

    end
  END
  call AssertIndent('ex', code)
endfunction
