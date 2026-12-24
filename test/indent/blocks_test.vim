function! Test_case_1() abort
  " mix format: skip (not valid Elixir)
  let code =<< trim END
    do
      something
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    defmodule Test do
      def lol do
        IO.inspect(:end)
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  let code =<< trim END
    defmodule Hello do
      def name, do: IO.puts("bobmarley")
      # expect next line starting here

      def name(param) do
        param
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  let code =<< trim END
    defmodule Hello do
      def name, do: IO.puts("bobmarley")

      def name(param) do
        param
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_5() abort
  let code =<< trim END
    def f do
      if true, do: 42
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_6() abort
  let code =<< trim END
    def f do
      x = :do
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_7() abort
  let code =<< trim END
    defmodule Test do
      def test do
        one =
          user
          |> build_assoc(:videos)
          |> Video.changeset()

        other =
          user2
          |> build_assoc(:videos)
          |> Video.changeset()
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_8() abort
  let code =<< trim END
    defmodule MyMod do
      def how_are_you do
        IO.puts("I'm filling bad :(")
        IO.puts("really bad")
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_9() abort
  let code =<< trim END
    defmodule MyMod do
      def how_are_you do
        "function return"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_10() abort
  let code =<< trim END
    scope "/", API do
      # Use the default browser stack
      pipe_through(:api)

      get("/url", Controller, :index)
      post("/url", Controller, :create)
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_11() abort
  let code =<< trim END
    def hello do
      {:ok, _} = TaskRunner.TaskStore.start_link(name: @task_store)
      {:ok, _} = Workspace.start_link()
      {:ok, pending_task_sup} = TaskRunner.PendingTaskSupervisor.start_link()
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_12() abort
  let code =<< trim END
    def handle_info(:tick, state = %{policy_iteration: []}) do
      state = put_in(state[:policy_iteration], state.policy)
      {:noreply, state}
    end
  END
  call AssertIndent('ex', code)
endfunction
