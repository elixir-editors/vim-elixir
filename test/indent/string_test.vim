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
