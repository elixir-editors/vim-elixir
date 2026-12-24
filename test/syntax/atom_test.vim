function! Test_atom_style_keyword_used_as_an_atom() abort
  let code =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [def: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code, 'elixirAtom', 'def')
  let code2 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defp: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code2, 'elixirAtom', 'defp')
  let code3 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defmodule: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code3, 'elixirAtom', 'defmodule')
  let code4 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defprotocol: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code4, 'elixirAtom', 'defprotocol')
  let code5 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defimpl: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code5, 'elixirAtom', 'defimpl')
  let code6 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defrecord: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code6, 'elixirAtom', 'defrecord')
  let code7 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defrecordp: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code7, 'elixirAtom', 'defrecordp')
  let code8 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defmacro: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code8, 'elixirAtom', 'defmacro')
  let code9 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defmacrop: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code9, 'elixirAtom', 'defmacrop')
  let code10 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defdelegate: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code10, 'elixirAtom', 'defdelegate')
  let code11 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defoverridable: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code11, 'elixirAtom', 'defoverridable')
  let code12 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defexception: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code12, 'elixirAtom', 'defexception')
  let code13 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defcallback: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code13, 'elixirAtom', 'defcallback')
  let code14 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [defstruct: 2, extract: 2]
    end
  END
  call AssertSyntax('ex', code14, 'elixirAtom', 'defstruct')
endfunction

function! Test_atom_style_keyword_used_as_an_atom_2() abort
  let code =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:def => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code, 'elixirAtom', 'def')
  let code2 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defp => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code2, 'elixirAtom', 'defp')
  let code3 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defmodule => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code3, 'elixirAtom', 'defmodule')
  let code4 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defprotocol => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code4, 'elixirAtom', 'defprotocol')
  let code5 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defimpl => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code5, 'elixirAtom', 'defimpl')
  let code6 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defrecord => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code6, 'elixirAtom', 'defrecord')
  let code7 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defrecordp => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code7, 'elixirAtom', 'defrecordp')
  let code8 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defmacro => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code8, 'elixirAtom', 'defmacro')
  let code9 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defmacrop => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code9, 'elixirAtom', 'defmacrop')
  let code10 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defdelegate => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code10, 'elixirAtom', 'defdelegate')
  let code11 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defoverridable => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code11, 'elixirAtom', 'defoverridable')
  let code12 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defexception => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code12, 'elixirAtom', 'defexception')
  let code13 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defcallback => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code13, 'elixirAtom', 'defcallback')
  let code14 =<< trim END
    defmodule XmlElement do
      require Record
      import Record, only: [:defstruct => 2, :extract => 2]
    end
  END
  call AssertSyntax('ex', code14, 'elixirAtom', 'defstruct')
endfunction

function! Test_atoms_as_part_of_a_comprehension() abort
  let code =<< trim END
    for kvp <- map, do: &atomize_key/1, into: %{}
  END
  call AssertSyntax('ex', code, 'elixirAtom', 'do')
  call AssertSyntax('ex', code, 'elixirAtom', 'into')
endfunction

function! Test_defoverridable() abort
  let code =<< trim END
    defmodule Test do
      defmacro __using__(_options) do
        quote do
          def init(args) do
            {:ok, args}
          end
          defoverridable init: 1
        end
      end
    end
  END
  call AssertSyntax('ex', code, 'elixirAtom', 'init:')
  let code2 =<< trim END
    defmodule Test do
      defmacro __using__(_options) do
        quote do
          def init(args) do
            {:ok, args}
          end
          defoverridable [init: 1]
        end
      end
    end
  END
  call AssertSyntax('ex', code2, 'elixirAtom', 'init:')
endfunction

function! Test_atom_style_atoms_used_in_keyword_list() abort
  let code =<< trim END
    def project do
      [
        docs: [
          groups_for_modules: [
            Protocols: [Enumerable],
          ]
        ]
      ]
    end
  END
  call AssertSyntax('ex', code, 'elixirAtom', 'Protocols:')
endfunction
