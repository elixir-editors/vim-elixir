function! Test_case_1() abort
  let code =<< trim END
    case some_function do
      :ok ->
        :ok

      {:error, :message} ->
        {:error, :message}
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    case Connection.open(rabbitmq) do
      {:ok, conn} ->
        Woody.info("CONNECTION_SUCCESSFUL")
        {:ok, chan} = Channel.open(conn)

      {:error, error} ->
        Woody.info("CONNECTION_FAILED")
        :timer.sleep(10000)
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  let code =<< trim END
    defmodule M do
      defp _fetch(result, key, deep_key) do
        case _fetch(result, key) do
          {:ok, val} ->
            case _fetch(val, deep_key) do
              :error -> {:error, :deep}
              res -> res
            end

          :error ->
            {:error, :shallow}
        end
      end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  let code =<< trim END
    case Connection.open(rabbitmq) do
      {:ok, conn} ->
        Woody.info("CONNECTION_SUCCESSFUL")
        {:ok, chan} = Channel.open(conn)

      {:error, error} ->
        Woody.info("CONNECTION_FAILED")
        :timer.sleep(10000)
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_5() abort
  let code =<< trim END
    decoded_msg =
      case JSON.decode(msg) do
        {:error, _} ->
          a = "a"
          b = "dasdas"
          ">#{a}<>#{b}<"

        {:ok, decoded} ->
          decoded
      end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_6() abort
  let code =<< trim END
    case Repo.insert(changeset) do
      {:ok, user} ->
        conn
        |> put_flash(:info, "%{user.name} created!")
        |> redirect(to: user_path(conn, :index))

      {:error, changeset} ->
        render(conn, "new.html", changeset: changeset)
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_7() abort
  let code =<< trim END
    case st do
      sym ->
        code =
          if true do
            :ok
          else
            :error
          end

        Logger.info(code)
        st
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_8() abort
  let code =<< trim END
    case world do
      "apple" ->
        IO.puts("its an apple")

        IO.puts("no really, its an apple")

      "orange" ->
        IO.puts("its not an apple")
        IO.puts("believe it or not")
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_9() abort
  let code =<< trim END
    case o do
      a ->
        e(fn -> f end)
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_10() abort
  let code =<< trim END
    case pattern do
      :* -> :ok
      _ -> :error
    end
  END
  call AssertIndent('ex', code)
endfunction
