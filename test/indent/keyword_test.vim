function! Test_case_1() abort
  let code =<< trim END
    def handle_call({:get_in_line_for_lock, key}, from, state) do
      queue = state[:queues][key] || :queue.new()
      queue = queue.in(from, queue)
      hello
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  " mix format: skip (not valid Elixir)
  let code =<< trim END
    if arg[:arg] do
      finish_time = Timex.Duration.now
      start_time = Mod.Mod.arg(@attr, fun(state))
      duration = Timex.Duration.diff(finish_time, start_time, :milliseconds)
      Mod.fun(:arg, arg, arg: arg, arg: arg, arg)
      e
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  " mix format: skip (not valid Elixir)
  let code =<< trim END
    Logger.metadata(
      task_id: state.recipe.task_id,
      hashed_id: state.recipe.config.some_id,
      task
    )
  END
  call AssertIndent('ex', code)
endfunction
