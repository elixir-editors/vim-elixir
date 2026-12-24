function! Test_case_1() abort
  let code =<< trim END
    def do
      some_func = fn x -> x end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    def do
      some_func =
        function do
          x -> x
        end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  let code =<< trim END
    def test do
      assert_raise Queue.Empty, fn ->
        Q.new() |> Q.deq!()
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  let code =<< trim END
    defmodule Test do
      def lol do
        Enum.map([1, 2, 3], fn x ->
          x * 3
        end)
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_5() abort
  let code =<< trim END
    fizzbuzz = fn
      0, 0, _ -> "FizzBuzz"
      0, _, _ -> "Fizz"
      _, 0, _ -> "Buzz"
      _, _, x -> x
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_6() abort
  let code =<< trim END
    fizzbuzz =
      function do
        0, 0, _ -> "FizzBuzz"
        0, _, _ -> "Fizz"
        _, 0, _ -> "Buzz"
        _, _, x -> x
      end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_7() abort
  " mix format: skip (mix would join or remove lines)
  let code =<< trim END
    {:ok, 0} = Mod.exec!(cmd, fn progress ->
      if event_handler do
        event_handler.({:progress_updated, progress})
      end
    end
    )
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_8() abort
  let code =<< trim END
    defp handle_chunk(:err, line, state) do
      update_in(state[:stderr], fn
        true -> true
        false -> false
      end)

      Map.update(state, :stderr, [line], &(&1 ++ [line]))
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_9() abort
  let code =<< trim END
    defp handle_chunk(:err, line, state) do
      update_in(state[:stderr], fn
        hello -> :ok
        world -> :ok
      end)

      Map.update(state, :stderr, [line], &(&1 ++ [line]))
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_10() abort
  let code =<< trim END
    fn ->
      nil
    end
  END
  call AssertIndent('ex', code)
endfunction
