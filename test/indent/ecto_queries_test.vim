function! Test_case_1() abort
  let code =<< trim END
    defmodule New do
      def do_query do
        from(user in Users,
          select: user.name,
          join: signup in Signups,
          where: user.id == signup.user_id
        )
      end
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_2() abort
  let code =<< trim END
    def smth do
      from = 1
      to = 7
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_3() abort
  " mix format: skip (not valid Elixir, even once completed)
  let code =<< trim END
    fromin,
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_4() abort
  let code =<< trim END
    query = from(u in query, select: u.city)
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_5() abort
  let code =<< trim END
    def do_query do
      where = [category: "fresh and new"]
      order_by = [desc: :published_at]
      select = [:id, :title, :body]
      from(Post, where: ^where, order_by: ^order_by, select: ^select)
    end
  END
  call AssertIndent('ex', code)
endfunction

function! Test_case_6() abort
  let code =<< trim END
    def alphabetical(query) do
      from(c in query, order_by: c.name)
    end
  END
  call AssertIndent('ex', code)
endfunction
