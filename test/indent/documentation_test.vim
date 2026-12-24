function! Test_case_1() abort
  let code =<< trim END
    defmodule Test do
      @doc """
      end
      """
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_bulk_indenting_doc_blocks() abort
  let code =<< trim END
    defmodule Test do
      @doc """
        do not reindent
            any indent that i do
          please
      """
    end
  END
  call AssertReindent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    defmodule Test do
      @doc """
      it should
      have reasonable
      default start indent when typed
      """
  END
  call AssertIndent('ex', code)
endfunction
