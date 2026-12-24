function! Test_defines_defmodule_keyword_as_elixirmoduledefine() abort
  let code =<< trim END
    defmodule HelloPhoenix.HelloController do
  END
  call AssertSyntax('ex', code, 'elixirModuleDefine', 'defmodule')
endfunction

function! Test_defines_module_name_as_elixirmoduledeclaration() abort
  let code =<< trim END
    defmodule HelloPhoenix.HelloController do
  END
  call AssertSyntax('ex', code, 'elixirModuleDeclaration', 'HelloPhoenix')
  call AssertSyntax('ex', code, 'elixirModuleDeclaration', '\.')
  call AssertSyntax('ex', code, 'elixirModuleDeclaration', 'HelloController')
endfunction

function! Test_does_not_define_module_name_as_elixiralias() abort
  let code =<< trim END
    defmodule HelloPhoenix.HelloController do
  END
  call AssertNoSyntax('ex', code, 'elixirAlias', 'HelloPhoenix.HelloController')
endfunction

function! Test_defines_do_keyword_as_elixirblock() abort
  let code =<< trim END
    defmodule HelloPhoenix.HelloController do
  END
  call AssertSyntax('ex', code, 'elixirBlock', 'do')
endfunction
