function! Test_decimal_positive_is_colorized() abort
  let code =<< trim END
    123
  END
  call AssertSyntax('ex', code, 'elixirNumber', '123')
endfunction

function! Test_decimal_negative_is_colorized() abort
  let code =<< trim END
    -123
  END
  call AssertSyntax('ex', code, 'elixirNumber', '123')
endfunction

function! Test_hexadecimal_positive_is_colorized() abort
  let code =<< trim END
    0xdeadbeaf
  END
  call AssertSyntax('ex', code, 'elixirNumber', '0xdeadbeaf')
endfunction

function! Test_hexadecimal_negative_is_colorized() abort
  let code =<< trim END
    -0xdeadbeaf
  END
  call AssertSyntax('ex', code, 'elixirNumber', '0xdeadbeaf')
endfunction

function! Test_octal_positive_is_colorized() abort
  let code =<< trim END
    0o777
  END
  call AssertSyntax('ex', code, 'elixirNumber', '0o777')
endfunction

function! Test_octal_negative_is_colorized() abort
  let code =<< trim END
    -0o777
  END
  call AssertSyntax('ex', code, 'elixirNumber', '0o777')
endfunction

function! Test_binary_positive_is_colorized() abort
  let code =<< trim END
    0b1011
  END
  call AssertSyntax('ex', code, 'elixirNumber', '0b1011')
endfunction

function! Test_binary_negative_is_colorized() abort
  let code =<< trim END
    -0b1011
  END
  call AssertSyntax('ex', code, 'elixirNumber', '0b1011')
endfunction
