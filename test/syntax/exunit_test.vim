function! Test_test_macro() abort
  let code =<< trim END
    test 'that stuff works' do
      assert true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitMacro', 'test')
endfunction

function! Test_describe_macro() abort
  let code =<< trim END
    describe 'some_function/1' do
      test 'that stuff works' do
        assert true
      end
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitMacro', 'describe')
endfunction

function! Test_setup_macro() abort
  let code =<< trim END
    setup do
      IO.puts "hi mom"
    end

    test 'that stuff works' do
      assert true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitMacro', 'setup')
endfunction

function! Test_setup_all_macro() abort
  let code =<< trim END
    setup_all do
      IO.puts "hi mom"
    end

    test 'that stuff works' do
      assert true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitMacro', 'setup_all')
endfunction

function! Test_on_exit_macro() abort
  let code =<< trim END
    setup_all do
      IO.puts "hi mom"
      on_exit fn() ->
        do_something
      end
    end

    test 'that stuff works' do
      assert true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitMacro', 'on_exit')
endfunction

function! Test_assert() abort
  let code =<< trim END
    test 'that stuff works' do
      assert true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'assert')
endfunction

function! Test_assert_in_delta() abort
  let code =<< trim END
    test 'that stuff works' do
      assert_in_delta true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'assert_in_delta')
endfunction

function! Test_assert_raise() abort
  let code =<< trim END
    test 'that stuff works' do
      assert_raise true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'assert_raise')
endfunction

function! Test_assert_receive() abort
  let code =<< trim END
    test 'that stuff works' do
      assert_receive true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'assert_receive')
endfunction

function! Test_assert_received() abort
  let code =<< trim END
    test 'that stuff works' do
      assert_received true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'assert_received')
endfunction

function! Test_catch_error() abort
  let code =<< trim END
    test 'that stuff works' do
      catch_error true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'catch_error')
endfunction

function! Test_catch_exit() abort
  let code =<< trim END
    test 'that stuff works' do
      catch_exit true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'catch_exit')
endfunction

function! Test_catch_throw() abort
  let code =<< trim END
    test 'that stuff works' do
      catch_throw true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'catch_throw')
endfunction

function! Test_flunk() abort
  let code =<< trim END
    test 'that stuff works' do
      flunk true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'flunk')
endfunction

function! Test_refute() abort
  let code =<< trim END
    test 'that stuff works' do
      refute true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'refute')
endfunction

function! Test_refute_in_delta() abort
  let code =<< trim END
    test 'that stuff works' do
      refute_in_delta true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'refute_in_delta')
endfunction

function! Test_refute_receive() abort
  let code =<< trim END
    test 'that stuff works' do
      refute_receive true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'refute_receive')
endfunction

function! Test_refute_received() abort
  let code =<< trim END
    test 'that stuff works' do
      refute_received true
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitAssert', 'refute_received')
endfunction

function! Test_doctest() abort
  let code =<< trim END
    module MyTest do
      doctest MyModule
    end
  END
  call AssertSyntax('ex', code, 'elixirExUnitMacro', 'doctest')
endfunction
