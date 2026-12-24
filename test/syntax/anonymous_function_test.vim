function! Test_anonymous_function() abort
  let code =<< trim END
    fn(_, state) -> state end
  END
  call AssertSyntax('ex', code, 'elixirAnonymousFunction', 'fn')
endfunction

function! Test_as_a_default_argument() abort
  let code =<< trim END
    def exec(func \\ fn(_, state) -> state end) do
    end
  END
  call AssertSyntax('ex', code, 'elixirAnonymousFunction', 'fn')
endfunction

function! Test_as_a_default_argument_in_a_module() abort
  let code =<< trim END
    defmodule HelloWorld do
      def exec(func \\ fn(_, state) -> state end) do
      end
    end
  END
  call AssertSyntax('ex', code, 'elixirAnonymousFunction', 'fn')
  call AssertSyntax('ex', code, 'elixirBlockDefinition', '^end')
endfunction
