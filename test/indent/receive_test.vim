function! Test_case_1() abort
  let code =<< trim END
    receive do
    after
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  " mix format: skip (not valid Elixir)
  let code =<< trim END
    def obtain_lock(pid, key, timeout \ 60_000) do
      case GenServer.call(pid, {:obtain_lock, key}) do
        :will_notify ->
          receive do
          after
            timeout ->
          end
        res -> res
      end
    end
  END
  call AssertIndent('ex', code)
endfunction
