function! Test_properly_folds_defmodule_m_do_fold_end_fold_not_in_fold() abort
  let code =<< trim END
    defmodule M do # fold
    end # fold
    "not in fold"
  END
  call AssertFold('ex', code)
endfunction

function! Test_properly_folds_defmodule_m_do_fold_def_some_func_do_fold_end_fold_end_fold_not_in_fold() abort
  let code =<< trim END
    defmodule M do # fold
      def some_func do # fold
      end # fold
    end # fold
    "not in fold"
  END
  call AssertFold('ex', code)
endfunction

function! Test_properly_folds_defmodule_m_do_def_some_func_do_fold_end_fold_end_not_in_fold() abort
  let code =<< trim END
    defmodule M do
      def some_func do # fold
      end # fold
    end
    "not in fold"
  END
  call AssertFold('ex', code)
endfunction

function! Test_properly_folds_if_true_do_fold_end_fold_not_in_fold() abort
  let code =<< trim END
    if true do # fold
    end # fold
    "not in fold"
  END
  call AssertFold('ex', code)
endfunction

function! Test_properly_folds_if_true_do_fold_nil_fold_else_fold_nil_fold_end_fold_not_in_fold() abort
  let code =<< trim END
    if true do # fold
      nil # fold
    else # fold
      nil # fold
    end # fold
    "not in fold"
  END
  call AssertFold('ex', code)
endfunction

function! Test_properly_folds_defmodule_m_do_def_some_func_do_fold_hello_fold_world_fold_fold_hello_world_end_end() abort
  let code =<< trim END
    defmodule M do
      def some_func do
        [ # fold
          :hello, # fold
          :world # fold
        ] # fold
        :hello_world
      end
    end
  END
  call AssertFold('ex', code)
endfunction

function! Test_properly_folds_defmodule_m_do_def_some_func_do_fold_hello_fold_world_fold_fold_hello_world_end_end_2() abort
  let code =<< trim END
    defmodule M do
      def some_func do
        { # fold
          :hello, # fold
          :world # fold
        } # fold
        :hello_world
      end
    end
  END
  call AssertFold('ex', code)
endfunction

function! Test_properly_folds_defmodule_m_do_def_some_func_do_fold_hello_a_fold_world_b_fold_fold_hello_world_end_end() abort
  let code =<< trim END
    defmodule M do
      def some_func do
        %{ # fold
          hello: "a", # fold
          world: "b" # fold
        } # fold
        :hello_world
      end
    end
  END
  call AssertFold('ex', code)
endfunction

function! Test_properly_folds_defmodule_m_do_def_some_func_do_user_fold_hello_a_fold_world_b_fold_fold_hello_world_end_end() abort
  let code =<< trim END
    defmodule M do
      def some_func do
        %User{ # fold
          hello: "a", # fold
          world: "b" # fold
        } # fold
        :hello_world
      end
    end
  END
  call AssertFold('ex', code)
endfunction
