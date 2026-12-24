function! Test_case_1() abort
  let code =<< trim END
    # do
    IO.puts(:test)
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    defmodule Foo do
      def run do
        list =
          File.read!("/path/to/file")
          |> String.split()

        # now start a new line
        # used to start here
        # but now starts here
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  let code =<< trim END
    defmodule Foo do
      def run(task) when task in [:t1, :t2] do
      end

      # now starts a new line
      # use to start here
      # but now starts here
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  let code =<< trim END
    receive do
      {{:lock_ready, ^key}, ^pid} ->
        nil
    after
      # NOTE: @jbodah 2017-03-28: we should do some math to adjust the timeout
      timeout ->
        {:error, :timed_out_waiting_for_lock}
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_bulk_indenting_comments() abort
  let code =<< trim END
    defmodule Test do
      # SELECT *
      #  FROM table
      # WHERE column = 123
      #   AND another_column = 456
    end
  END
  call AssertReindent('ex', code)
endfunction
