function! Test_unused() abort
  let code =<< trim END
    def handle_call(:pop, _from, [h|stack]) do
      { :reply, h, stack }
    end
  END
  call AssertSyntax('ex', code, 'elixirUnusedVariable', '_from')
endfunction

function! Test_unused_in_function_body() abort
  let code =<< trim END
    def handle_call(:pop)
      Hello._from
    end
  END
  call AssertNoSyntax('ex', code, 'elixirUnusedVariable', '_from')
endfunction

function! Test_unused_multiple_lines() abort
  let code =<< trim END
    def handle_call(:pop,
                    _from,
                    [h|stack]) do
      { :reply, h, stack }
    end
  END
  call AssertSyntax('ex', code, 'elixirUnusedVariable', '_from')
endfunction

function! Test_unused_single_char() abort
  let code =<< trim END
    def call(:pop, _, [h|stack]) do
      { :reply, h, stack }
    end
  END
  call AssertSyntax('ex', code, 'elixirUnusedVariable', '_')
endfunction

function! Test_unused_in_pattern_match() abort
  let code =<< trim END
    def sign_in(conn, %{
      "data" => %{
        "type" => "doctor",
        "attributes" => %{
          "institution_code" => institution_code,
          "password" => password,
          "email_or_phone" => email_or_phone}}}, _user, _claims) do
      :ok
    end
  END
  call AssertSyntax('ex', code, 'elixirUnusedVariable', '_user')
  call AssertSyntax('ex', code, 'elixirUnusedVariable', '_claims')
endfunction

function! Test_unused_in_anonymous_function_inline() abort
  let code =<< trim END
    fun = fn _unused -> false end
  END
  call AssertSyntax('ex', code, 'elixirUnusedVariable', '_unused')
endfunction

function! Test_unused_in_anonymous_function_multiple_lines() abort
  let code =<< trim END
    fun  = fn
      ([], _unused) -> true
    end
  END
  call AssertSyntax('ex', code, 'elixirUnusedVariable', '_unused')
endfunction

function! Test_unused_in_pattern_matching() abort
  let code =<< trim END
    _unused = false
  END
  call AssertSyntax('ex', code, 'elixirUnusedVariable', '_unused')
endfunction
