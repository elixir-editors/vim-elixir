function! Test_case_1() abort
  " mix format: skip (mix would join lines)
  let code =<< trim END
    def example do
      [ :foo,
        :bar,
        :baz ]
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    [
      [
        :foo
      ]
    ]
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  " mix format: skip (mix would join lines)
  let code =<< trim END
    def project do
      [ name: "mix",
        version: "0.1.0",
        deps: deps ]
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  " mix format: skip (mix would join lines)
  let code =<< trim END
    def config do
      [ name:
        "John" ]
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_5() abort
  let code =<< trim END
    def test do
      [
        {:cowboy, github: "extend/cowboy"},
        {:dynamo, "0.1.0-dev", github: "elixir-lang/dynamo"},
        {:ecto, github: "elixir-lang/ecto"},
        {:pgsql, github: "semiocast/pgsql"}
      ]
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_6() abort
  " mix format: skip (mix would join lines)
  let code =<< trim END
    def test do
      [ [:a, :b, :c],
        [:d, :e, :f] ]
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_7() abort
  let code =<< trim END
    def test do
      [
        app: :first,
        version: "0.0.1",
        dynamos: [First.Dynamo],
        compilers: [:elixir, :dynamo, :ecto, :app],
        env: [prod: [compile_path: "ebin"]],
        compile_path: "tmp/first/ebin",
        deps: deps
      ]
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_8() abort
  let code =<< trim END
    def project do
      [
        {:bar, path: "deps/umbrella/apps/bar"},
        {:umbrella, path: "deps/umbrella"}
      ]
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_9() abort
  let code =<< trim END
    def test do
      a = [
        %{
          foo: 1,
          bar: 2
        }
      ]

      b = %{
        [
          :foo,
          :bar
        ]
      }

      [
        a,
        b
      ]
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_10() abort
  let code =<< trim END
    def create(conn, %{
          "grant_type" => "password",
          "username" => username,
          "password" => password
        }) do
      1
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_11() abort
  let code =<< trim END
    def double(x) do
      add(
        x,
        y
      )
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_12() abort
  let code =<< trim END
    def double(x) do
      add(
        x,
        y,
        w,
        z
      )
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_13() abort
  let code =<< trim END
    def double(x) do
      result =
        add(
          x,
          z
        )

      div(result, 2)
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_14() abort
  " mix format: skip (not valid Elixir)
  let code =<< trim END
    defmodule Module do
      @person1 { name: "name",
        age: 18,
        enabled?: true }
      @person2 { name: "other name",
        age: 21,
        enabled?: false }
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_15() abort
  let code =<< trim END
    def test_another_feature do
      assert json_response(conn, 200) == %{
               "results" => [
                 %{
                   "id" => result.id
                 }
               ]
             }
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_16() abort
  " mix format: skip (mix would join lines)
  let code =<< trim END
    defmodule Mod do
      def test do
        foo == %{
        }

        assert json_response == %{
                 "id" => "identifier"
               }
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_17() abort
  let code =<< trim END
    defmodule Mod do
      def fun do
        json_logger = Keyword.merge(Application.get_env(:logger, :json_logger, []), options)
        Application.put_env(:logger, :json_logger, json_logger)
        level = Keyword.get(json_logger, :level)

        %{level: level, output: :console}
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_18() abort
  let code =<< trim END
    defmodule Mod do
      def fun do
        Enum.each(s.routing_keys, fn k -> Queue.bind(chan, s.queue, s.exchange, routing_key: k) end)
        Basic.consume(chan, s.queue, nil, no_ack: true)
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_19() abort
  let code =<< trim END
    def init(_) do
      children = [
        worker(QueueSet, [[name: @queue_set]]),
        worker(Producer, [[name: @producer]]),
        worker(ConsumerSupervisor, [[{@producer, max_demand: @max_executors}]])
      ]

      supervise(children, strategy: :one_for_one)
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_item_at_the_end_of_a_very_long_list_is_fast() abort
  let code = ['def f do', '  ['] + repeat(['    :a,'], 5000) + ['']
  call AssertIndentTime('ex', code, len(code), 250)
endfunction

function! Test_many_arguments_without_parentheses() abort
  let code = ['defmodule A do', '  defstruct a: nil,'] + repeat(['            b: nil,'], 40) + ['            c: nil', 'end']
  call AssertIndent('ex', code)
endfunction
