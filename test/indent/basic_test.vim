function! Test_case_1() abort
  let code =<< END

defmodule Hello do
END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    defmodule Hello do
      def some_func do
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  let code =<< trim END
    defmodule Hello do
      def some_func do
      end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  let code =<< trim END
    defmodule Hello do
      def some_func do
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_5() abort
  let code =<< trim END
    defmodule Hello.World do
      def some_func do
        IO.puts("hello world")
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_6() abort
  let code =<< trim END
    defmodule Hello.World do
      def some_func do
        IO.puts("hello world")
      end

      def some_other_func do
        IO.puts("hello world")
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_7() abort
  let code =<< trim END
    defmodule Hello.World do
      def some_func do
        IO.puts("hello world")
      end

      def some_other_func do
        IO.puts("hello world")
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_8() abort
  let code =<< trim END
    defmodule Hello.World do
      def some_func do
        IO.puts("hello world")
      end

      def some_other_func do
        IO.puts("hello world")
        IO.puts("hello world")
        IO.puts("hello world")
        IO.puts("hello world")
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_9() abort
  let code =<< trim END
    defmodule Hello.World do
      def some_func do
        IO.puts("hello world")
      end

      def some_other_func do
        if blah? do
          blah
        else
          not_blah
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_10() abort
  let code =<< trim END
    defmodule Hello.World do
      def some_func do
        IO.puts("hello world")
      end

      def some_other_func do
        if blah? do
          blah
        else
          not_blah
        end

        if blah? do
          blah
        else
          not_blah
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_11() abort
  let code =<< trim END
    defmodule Hello.World do
      def some_func do
        IO.puts("hello world")
      end

      def some_other_func do
        if blah? do
          blah

          if blah? do
            blah
          else
            not_blah
          end
        else
          not_blah
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_12() abort
  let code =<< trim END
    defmodule Hello.World do
      def some_func do
        cond do
          {:abc} -> false
          _ -> true
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_13() abort
  " mix format: skip (mix would join or remove lines)
  let code =<< trim END
    defmodule Hello.World do
      def some_func do
        cond do
          {:abc} -> false

          _ -> true
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_14() abort
  let code =<< trim END
    defmodule Hello.World do
      def some_func do
        cond do
          {:abc} ->
            say_hello
            say_goodbye

          _ ->
            say_hello
            say_goodbye
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_15() abort
  let code =<< trim END
    defmodule Hello.World do
      def some_func do
        cond do
          {:abc} ->
            cond do
              {:abc} ->
                say_hello
                say_goodbye

              _ ->
                say_hello
                say_goodbye
            end

            say_hello
            say_goodbye

          _ ->
            say_hello
            say_goodbye
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_16() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        case word do
          :one -> :two
          :high -> :low
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_17() abort
  " mix format: skip (mix would join or remove lines)
  let code =<< trim END
    defmodule Hello do
      def hello do
        case word do
          :one -> :two

          :high -> :low
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_18() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        case word do
          :one ->
            :two

          :high ->
            :low
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_19() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        case word do
          :one ->
            case word do
              :one ->
                :two

              :high ->
                :low
            end

            :two

          :high ->
            :low
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_20() abort
  let code =<< trim END
    defmodule Hello do
      defmacro hello do
        quote do
          blah
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_21() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        unless blah do
          blah
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_22() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        if stinky?, do: clean
        if smelly?, do: clean
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_23() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name =
          "one"

        street =
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_24() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name =
          "one"

        street =
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_25() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name = "one"
        street = "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_26() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name ==
          "one"

        street ==
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_27() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name == "one"
        street == "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_28() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name ===
          "one"

        street ===
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_29() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name === "one"
        street === "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_30() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name !=
          "one"

        street !=
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_31() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name != "one"
        street != "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_32() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name !==
          "one"

        street !==
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_33() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name !== "one"
        street !== "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_34() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name <=
          "one"

        street <=
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_35() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name <= "one"
        street <= "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_36() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name >=
          "one"

        street >=
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_37() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name >= "one"
        street >= "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_38() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name <>
          "one"

        street <>
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_39() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name <> "one"
        street <> "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_40() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name &&
          "one"

        street &&
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_41() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name && "one"
        street && "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_42() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name ||
          "one"

        street ||
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_43() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name || "one"
        street || "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_44() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name +
          "one"

        street +
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_45() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name + "one"
        street + "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_46() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name -
          "one"

        street -
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_47() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name - "one"
        street - "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_48() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name *
          "one"

        street *
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_49() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name * "one"
        street * "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_50() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name /
          "one"

        street /
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_51() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name / "one"
        street / "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_52() abort
  " mix format: skip (mix would join or remove lines)
  let code =<< trim END
    defmodule Hello do
      def hello do
        name ~~~
          "one"
        street ~~~
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_53() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name(~~~"one")
        street(~~~"two")
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_54() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name ^^^
          "one"

        street ^^^
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_55() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name ^^^ "one"
        street ^^^ "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_56() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name <<<
          "one"

        street <<<
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_57() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name <<< "one"
        street <<< "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_58() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name >>>
          "one"

        street >>>
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_59() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name >>> "one"
        street >>> "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_60() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name |||
          "one"

        street |||
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_61() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name ||| "one"
        street ||| "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_62() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name &&&
          "one"

        street &&&
          "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_63() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name &&& "one"
        street &&& "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_64() abort
  let code =<< trim END
    defmodule Hi do
      def hi do
        fn hello ->
          :world
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_65() abort
  let code =<< trim END
    defmodule Hello do
      def hello do
        name = "one"
        street = "two"
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_66() abort
  let code =<< trim END
    defmodule Hi do
      def hi do
        fn hello -> :world end
        fn hello -> :world end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_67() abort
  let code =<< trim END
    defmodule Hi do
      def hi do
        fn hello ->
          case hello do
            :one ->
              case word do
                :one ->
                  :two

                :high ->
                  :low
              end

              :two

            :high ->
              :low
          end
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_68() abort
  " mix format: skip (mix would join or remove lines)
  let code =<< trim END
    hello =
      "str"
      |> Pipe.do_stuff
      |> Pipe.do_stuff

      |> Pipe.do_stuff
      |> Pipe.do_stuff(fn ->
        more stuff
      end)

      |> Pipe.do_stuff
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_69() abort
  let code =<< trim END
    defmodule Hi do
      defp hi do
        :hello
      end

      defp hi do
        :hello
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_70() abort
  let code =<< trim END
    defmodule Hi do
      defp hi do
        [
          :one,
          :two,
          fn ->
            :three
          end,
          :four
        ]
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_71() abort
  let code =<< trim END
    defmodule Hi do
      defp hi do
        {
          :one,
          :two,
          fn ->
            :three
          end,
          :four
        }
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_72() abort
  let code =<< trim END
    defmodule Hi do
      defp hi do
        %Struct{
          :one,
          :two,
          fn ->
            :three
          end,
          :four
        }
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_73() abort
  let code =<< trim END
    defmodule Hi do
      defp hi do
        %{
          :one,
          :two,
          fn ->
            :three
          end,
          :four
        }
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_74() abort
  let code =<< trim END
    defmodule Hi do
      defp hi do
        try do
          raise "boom"
        rescue
          e in errs ->
            IO.puts("one")

          _ ->
            IO.puts("one")
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_75() abort
  let code =<< trim END
    defmodule Hi do
      defp hi do
        try do
          raise "wtf"
        catch
          e ->
            IO.puts("one")

          _ ->
            IO.puts("one")
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_76() abort
  let code =<< trim END
    defmodule Hi do
      defp hi do
        receive do
          {:hello, world} ->
            :ok
        after
          1000 ->
            IO.puts("one")

          2000 ->
            IO.puts("one")
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_77() abort
  let code =<< trim END
    defmodule Hi do
      defp hi do
        receive do
          {:hello, world} ->
            :ok

          _ ->
            :err
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_78() abort
  let code =<< trim END
    defmodule Hi do
      defp hi do
        fn
          :ok ->
            IO.puts(:ok)

          _ ->
            IO.puts(:err)
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_79() abort
  let code =<< trim END
    defmodule Hi do
      defp hi do
        fn
          :ok -> IO.puts(:ok)
          _ -> IO.puts(:err)
        end
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_80() abort
  let code =<< trim END
    fun2 = fn :foo ->
      :bar
      'end'
    end

  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_81() abort
  let code =<< trim END
    fun2 = fn :foo ->
      :bar
      'end'
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_82() abort
  let code =<< trim END
    fun3 = fn :foo ->
      :bar
      :send
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_83() abort
  let code =<< trim END
    defmodule Hi do
      def hello_world do
        "end"
        'end'
      end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_line_after_a_top_level_call() abort
  let code =<< trim END
    x = 1
    foo(a)
    y = 2
  END
  call AssertIndent('ex', code)
endfunction

function! Test_attributes_far_from_the_start_of_a_module() abort
  let code = ['defmodule A do'] + repeat(['  @a foo(1)'], 35) + ['end']
  call AssertIndent('ex', code)
endfunction
