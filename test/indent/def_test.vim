function! Test_case_1() abort
  let code =<< trim END
    def handle_call({:release_lock, key}, _from, state) do
      case get_lock(state, key) do
        nil ->
          {:reply, {:error, :already_unlocked}, state}

        _ ->
          new_state = delete_lock(state, key)
          {:reply, :ok, new_state}
      end
    end

    def
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  " mix format: skip (mix would join or remove lines)
  let code =<< trim END
    defmodule Hello do
      def hello do
      end









































      def world do
      end
    end
  END
  call AssertIndent('ex', code)
endfunction
