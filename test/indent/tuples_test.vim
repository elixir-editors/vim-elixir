function! Test_case_1() abort
  " mix format: skip (mix would join lines)
  let code =<< trim END
    def xpto do
      { :a,
        :b,
        :c }
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    def method do
      {
        :bar,
        path: "deps/umbrella/apps/bar"
      }
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  let code =<< trim END
    x = [
      {:text, "asd {"},
      {:text, "qwe"}
    ]
  END
  call AssertIndent('ex', code)
endfunction
