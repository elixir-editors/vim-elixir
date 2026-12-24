function! Test_bulk_indenting_strings() abort
  let code =<< trim END
    defp sql do
      """
      SELECT *
        FROM table
       WHERE column = 123
         AND another_column = 456
      """
    end
  END
  call AssertReindent('ex', code)
endfunction

function! Test_argument_after_a_string_argument() abort
  let code =<< trim END
    def f do
      foo "abc",
          :b
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_string_continuation_at_column_zero() abort
  let code =<< trim END
    defmodule A do
      @query "SELECT *
    FROM table"
    end
  END
  call AssertReindent('ex', code)
endfunction
