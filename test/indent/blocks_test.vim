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

function! Test_do_after_argument_on_next_line() abort
  let code =<< trim END
    describe "sessions" do
      test "keeps the user signed in after the password was changed in another browser window",
           %{conn: conn, user: user} do
        conn = get(conn, "/")

        assert html_response(conn, 200)
        assert current_user(conn) == user
      end

      test "another one" do
        :ok
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_do_after_multiline_map() abort
  let code =<< trim END
    test "keeps the user signed in after the password was changed in another browser window",
         %{
           conn: conn,
           user: user
         } do
      conn = get(conn, "/")
      assert current_user(conn) == user
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_do_after_guard() abort
  let code =<< trim END
    defp request(method, url, headers, body, options)
         when is_binary(url) and is_list(headers) do
      headers = normalize(headers)

      send_request(method, url, headers, body, options)
    end
  END
  call AssertReindentFrom('ex', code, 3)
endfunction

function! Test_do_after_guard_of_multiline_head() abort
  let code =<< trim END
    defp request(
           method,
           url
         )
         when is_atom(method) do
      request(method, url, [], "", [])
    end
  END
  call AssertReindentFrom('ex', code, 6)
endfunction

function! Test_do_after_generators() abort
  let code =<< trim END
    for {name, value} <-
          Application.get_all_env(:my_app),
        is_binary(value),
        value != "" do
      name = to_string(name)
      {name, value}
    end
  END
  call AssertReindentFrom('ex', code, 5)
endfunction

" The `do` of these belongs to the `for`, not to the line above it
function! Test_do_after_assignment() abort
  let code =<< trim END
    workers =
      for name <- names do
        worker(name)
      end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_do_in_list() abort
  let code =<< trim END
    children = [
      Repo,
      for name <- names do
        worker(name)
      end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_do_in_arguments() abort
  " mix format: skip (mix would move the first argument to its own line)
  let code =<< trim END
    start_all(supervisor,
      for name <- names do
        worker(name)
      end
  END
  call AssertIndent('ex', code)
endfunction
