if !exists("g:elixir_indent_max_lookbehind")
  let g:elixir_indent_max_lookbehind = 30
endif

let s:binary_operator = '\%(=\|<>\|>>>\|<=\|||\|+\|\~\~\~\|-\|&&\|<<<\|/\|\^\^\^\|\*\)'

" Return the effective value of 'shiftwidth'
function! s:sw()
  return &shiftwidth == 0 ? &tabstop : &shiftwidth
endfunction

function! elixir#indent#indent(lnum)
  let lnum = a:lnum
  let text = getline(lnum)
  let prev_nb_lnum = prevnonblank(lnum-1)
  let prev_nb_text = getline(prev_nb_lnum)

  call s:debug("==> Indenting line " . lnum)
  call s:debug("text = '" . text . "'")

  let [_, curs_lnum, curs_col, _] = getpos('.')
  call cursor(lnum, 0)

  let handlers = [
        \'inside_embedded_view',
        \'top_of_file',
        \'starts_with_string_continuation',
        \'following_trailing_binary_operator',
        \'starts_with_pipe',
        \'starts_with_binary_operator',
        \'continued_arguments',
        \'inside_block',
        \'starts_with_end',
        \'inside_generic_block',
        \'follow_prev_nb'
        \]
  for handler in handlers
    call s:debug('testing handler elixir#indent#handle_'.handler)
    let context = {'lnum': lnum, 'text': text, 'first_nb_col': match(text, '\S') + 1, 'prev_nb_lnum': prev_nb_lnum, 'prev_nb_text': prev_nb_text}
    let indent = function('elixir#indent#handle_'.handler)(context)
    if indent == -2
      " Keep indent the same
      call s:debug('line '.lnum.': elixir#indent#handle_'.handler.' returned -2; returning indent of -1')
      call cursor(curs_lnum, curs_col)
      return -1
    elseif indent != -1
      call s:debug('line '.lnum.': elixir#indent#handle_'.handler.' returned '.indent)
      call cursor(curs_lnum, curs_col)
      return indent
    endif
  endfor

  call s:debug("defaulting")
  call cursor(curs_lnum, curs_col)
  return 0
endfunction

function! s:debug(str)
  if exists("g:elixir_indent_debug") && g:elixir_indent_debug
    echom a:str
  endif
endfunction

function! s:starts_with(context, expr)
  return s:_starts_with(a:context.text, a:expr, a:context.lnum)
endfunction

function! s:prev_starts_with(context, expr)
  return s:_starts_with(a:context.prev_nb_text, a:expr, a:context.prev_nb_lnum)
endfunction

function! s:in_embedded_view()
  let groups = map(synstack(line('.'), col('.')), "synIDattr(v:val, 'name')")
  for group in ['elixirPhoenixESigil', 'elixirLiveViewSigil', 'elixirSurfaceSigil', 'elixirHeexSigil']
    if index(groups, group) >= 0
      return 1
    endif
  endfor

  return 0
endfunction

" Returns 0 or 1 based on whether or not the text starts with the given
" expression and is not a string or comment
function! s:_starts_with(text, expr, lnum)
  let pos = match(a:text, '^\s*'.a:expr)
  if pos == -1
    return 0
  else
    " NOTE: @jbodah 2017-02-24: pos is the index of the match which is
    " zero-indexed. Add one to make it the column number
    if s:is_string_or_comment(a:lnum, pos + 1)
      return 0
    else
      return 1
    end
  end
endfunction

function! s:prev_ends_with(context, expr)
  return s:_ends_with(a:context.prev_nb_text, a:expr, a:context.prev_nb_lnum)
endfunction

" Returns 0 or 1 based on whether or not the text ends with the given
" expression and is not a string or comment
function! s:_ends_with(text, expr, lnum)
  let pos = match(a:text, a:expr.'\s*$')
  if pos == -1
    return 0
  else
    if s:is_string_or_comment(a:lnum, pos + 1)
      return 0
    else
      return 1
    end
  end
endfunction

" Returns 0 or 1 based on whether or not the given line number and column
" number pair is a string or comment
function! s:is_string_or_comment(line, col)
  return s:syntax_name(a:line, a:col) =~ '\%(String\|Comment\|CharList\)'
endfunction

function! s:syntax_name(line, col)
  return synIDattr(synID(a:line, a:col, 1), "name")
endfunction

" Skip expression for searchpair. Returns 0 or 1 based on whether the value
" under the cursor is a string or comment
function! elixir#indent#searchpair_back_skip()
  " NOTE: @jbodah 2017-02-27: for some reason this function gets called with
  " and index that doesn't exist in the line sometimes. Detect and account for
  " that situation
  let curr_col = col('.')
  if getline('.')[curr_col-1] == ''
    let curr_col = curr_col-1
  endif
  return s:is_string_or_comment(line('.'), curr_col)
endfunction

" mix format indents a bracket further when it is opened inside the first
" argument of a call written without parentheses, by the width of the call name:
"
"   assert x == %{         def create(conn, %{
"            a: 1                a: 1
"          }                   }) do
"
" Returns that extra width for the line opening the bracket, or 0
function! s:nested_argument_offset(text)
  let call = matchstr(a:text, '^\s*\zs[a-z_]\w*[?!]\=\s\+')
  if call == '' || call =~ '^with\>' || a:text !~ '[\[{(]\s*$'
    return 0
  endif

  " The argument must not itself be a bracket, keyword key or operator
  let argument = matchstr(a:text, '^\s*[a-z_]\w*[?!]\=\s\+\zs.*')
  if argument =~ '^\%([\[{(%=+\-*/<>|&!.^~]\|\w\+:\|\%(in\|when\|and\|or\|do\)\>\)'
    return 0
  endif

  " A comma outside brackets means the bracket belongs to a later argument
  let depth = 0
  for char in split(substitute(argument, '"[^"]*"', '', 'g'), '\zs')
    if char =~ '[\[{(]'
      let depth += 1
    elseif char =~ '[\]})]'
      let depth -= 1
    elseif char == ',' && depth == 0
      return 0
    endif
  endfor

  return strlen(call)
endfunction

" The indent that a block opened on this line is relative to. For a line like
" `}) do` that is the line which opened the bracket
function! s:block_indent(lnum)
  let curs = getpos('.')
  let call_lnum = s:call_of_block(a:lnum)
  let indent = indent(call_lnum ? call_lnum : s:bracket_start(a:lnum))
  call setpos('.', curs)
  return indent
endfunction

" The line opening the bracket that `lnum` starts by closing, or `lnum` itself
function! s:bracket_start(lnum)
  let col = match(getline(a:lnum), '^\s*\zs[\]})]') + 1
  if col == 0
    return a:lnum
  endif

  call cursor(a:lnum, col)
  let open_lnum = searchpair('[\[{(]', '', '[\]})]', 'bnW', 'elixir#indent#searchpair_back_skip()')
  return open_lnum ? open_lnum : a:lnum
endfunction

" The arguments of a call without parentheses can span several lines before its
" `do`:
"
"   test "name",                 defp name(arg)
"        %{conn: conn} do             when arg > 0 do
"     body                         body
"   end                          end
"
" Returns the line where the call that owns the `do` at the end of `lnum`
" starts, or 0 if that is not on an earlier line
function! s:call_of_block(lnum)
  let text = getline(a:lnum)
  if !s:_ends_with(text, s:keyword('do'), a:lnum)
    return 0
  endif

  let continued = '\%(,\|' . s:binary_operator . '\|' . s:keyword('and\|or\|in\|when') . '\)'
  " A name and its first argument, unlike `name = value` or `name ++ value`
  let operator = '\%([-+*/=<>|&!.^~\\:]\+\|\%(not\s\+\)\=in\|and\|or\|when\)\%(\s\|$\)'
  let call = '^\s*\C[a-z_]\w*[?!]\=\s\+\%(' . operator . '\)\@!\S'

  let call_lnum = 0
  let lnum = a:lnum
  while a:lnum - lnum < g:elixir_indent_max_lookbehind
    let prev_lnum = s:bracket_start(lnum)
    if prev_lnum == lnum
      let prev_lnum = prevnonblank(lnum - 1)
      if !s:_starts_with(getline(lnum), s:keyword('when'), lnum)
            \ && !s:_ends_with(getline(prev_lnum), continued, prev_lnum)
        break
      endif
    endif
    let lnum = prev_lnum
    if getline(lnum) =~ call
      let call_lnum = lnum
    endif
  endwhile
  if call_lnum == 0
    return 0
  endif

  " In a bracket that is still open, the lines above can be other elements
  call cursor(a:lnum, match(text, '\C\<do\s*$') + 1)
  let in_bracket = searchpair('[\[{(]', '', '[\]})]', 'bnW', 'elixir#indent#searchpair_back_skip()', call_lnum)
  return in_bracket ? 0 : call_lnum
endfunction

" DRY up regex for keywords that 1) makes sure we only look at complete words
" and 2) ignores atoms
function! s:keyword(expr)
  return ':\@<!\<\C\%('.a:expr.'\)\>:\@!'
endfunction

" Start at the end of text and search backwards looking for a match. Also peek
" ahead if we get a match to make sure we get a complete match. This means
" that the result should be the position of the start of the right-most match
function! s:find_last_pos(lnum, text, match)
  let last = len(a:text) - 1
  let c = last

  while c >= 0
    let substr = strpart(a:text, c, last)
    let peek = strpart(a:text, c - 1, last)
    let ss_match = match(substr, a:match)
    if ss_match != -1
      let peek_match = match(peek, a:match)
      if peek_match == ss_match + 1
        if !s:is_string_or_comment(a:lnum, c + ss_match + 1)
          return c + ss_match
        end
      end
    end
    let c -= 1
  endwhile

  return -1
endfunction

" Aligns with the value following the last `=` on the previous line
function! s:indent_after_match_operator(context)
  let match_operator = '\%(!\|=\|<\|>\)\@<!=\%(=\|>\|\~\)\@!'
  let prev_lnum = a:context.prev_nb_lnum
  let pos = s:find_last_pos(prev_lnum, a:context.prev_nb_text, match_operator)
  if pos == -1
    return indent(prev_lnum)
  endif

  let next_word_pos = match(strpart(a:context.prev_nb_text, pos + 1), '\S')
  if next_word_pos == -1
    return indent(prev_lnum) + s:sw()
  endif

  return pos + 1 + next_word_pos
endfunction

function! elixir#indent#handle_inside_embedded_view(context)
  if !s:in_embedded_view()
    return -1
  endif

  " Multi-line Surface data delimiters
  let pair_lnum = searchpair('{{', '', '}}', 'bW', "line('.') == ".a:context.lnum." || s:is_string_or_comment(line('.'), col('.'))", max([0, a:context.lnum - g:elixir_indent_max_lookbehind]))
  if pair_lnum
    if a:context.text =~ '}}$'
      return indent(pair_lnum)
    elseif a:context.text =~ '}}*>$'
      return -1
    elseif s:prev_ends_with(a:context, '[\|%{')
      return indent(a:context.prev_nb_lnum) + s:sw()
    elseif a:context.prev_nb_text =~ ',$'
      return indent(a:context.prev_nb_lnum)
    else
      return indent(pair_lnum) + s:sw()
    endif
  endif

  " Multi-line opening tag -- >, />, or %> are on a different line that their opening <
  let pair_lnum = searchpair('^\s\+<.*[^>]$', '', '^[^<]*[/%}]\?>$', 'bW', "line('.') == ".a:context.lnum." || s:is_string_or_comment(line('.'), col('.'))", max([0, a:context.lnum - g:elixir_indent_max_lookbehind]))
  if pair_lnum
    if a:context.text =~ '^\s\+\%\(>\|\/>\|%>\|}}>\)$'
      call s:debug("current line is a lone >, />, or %>")
      return indent(pair_lnum)
    elseif a:context.text =~ '\%\(>\|\/>\|%>\|}}>\)$'
      call s:debug("current line ends in >, />, or %>")
      if s:prev_ends_with(a:context, ',')
        return indent(a:context.prev_nb_lnum)
      else
        return -1
      endif
    else
      call s:debug("in the body of a multi-line opening tag")
      return indent(pair_lnum) + s:sw()
    endif
  endif

  " Special cases
  if s:prev_ends_with(a:context, '^[^<]*do\s%>')
    call s:debug("prev line closes a multi-line do block")
    return indent(a:context.prev_nb_lnum)
  elseif a:context.prev_nb_text =~ 'do\s*%>$'
    call s:debug("prev line opens a do block")
    return indent(a:context.prev_nb_lnum) + s:sw()
  elseif a:context.text =~ '^\s\+<\/[a-zA-Z0-9\.\-_]\+>\|<% end %>'
    call s:debug("a single closing tag")
    if a:context.prev_nb_text =~ '^\s\+<[^%\/]*[^/]>.*<\/[a-zA-Z0-9\.\-_]\+>$'
      call s:debug("opening and closing tags are on the same line")
      return indent(a:context.prev_nb_lnum) - s:sw()
    elseif a:context.prev_nb_text =~ '^\s\+<[^%\/]*[^/]>\|\s\+>' 
      call s:debug("prev line is opening html tag or single >")
      return indent(a:context.prev_nb_lnum)
    elseif s:prev_ends_with(a:context, '^[^<]*\%\(do\s\)\@<!%>')
      call s:debug("prev line closes a multi-line eex tag")
      return indent(a:context.prev_nb_lnum) - 2 * s:sw()
    else
      return indent(a:context.prev_nb_lnum) - s:sw()
    endif
  elseif a:context.text =~ '^\s*<%\s*\%(end\|else\|catch\|rescue\)\>.*%>'
    call s:debug("eex middle or closing eex tag")
    return indent(a:context.prev_nb_lnum) - s:sw()
  elseif a:context.prev_nb_text =~ '\s*<\/\|<% end %>$'
    call s:debug("prev is closing tag")
    return indent(a:context.prev_nb_lnum)
  elseif a:context.prev_nb_text =~ '^\s\+<[^%\/]*[^/]>.*<\/[a-zA-Z0-9\.\-_]\+>$'
    call s:debug("opening and closing tags are on the same line")
    return indent(a:context.prev_nb_lnum)
  elseif s:prev_ends_with(a:context, '^\s\+\/>')
    call s:debug("prev ends with a single \>")
    return indent(a:context.prev_nb_lnum)
  elseif s:prev_ends_with(a:context, '^[^<]*\/>')
    call s:debug("prev line is closing a multi-line self-closing tag")
    return indent(a:context.prev_nb_lnum) - s:sw()
  elseif s:prev_ends_with(a:context, '^\s\+<.*\/>')
    call s:debug("prev line is closing self-closing tag")
    return indent(a:context.prev_nb_lnum)
  elseif a:context.prev_nb_text =~ '^\s\+%\?>$'
    call s:debug("prev line is a single > or %>")
    return indent(a:context.prev_nb_lnum) + s:sw()
  endif

  " Simple HTML (ie, opening tag is not split across lines)
  let pair_lnum = searchpair('^\s\+<[^%\/].*[^\/>]>$', '', '^\s\+<\/\w\+>$', 'bW', "line('.') == ".a:context.lnum." || s:is_string_or_comment(line('.'), col('.'))", max([0, a:context.lnum - g:elixir_indent_max_lookbehind]))
  if pair_lnum
    call s:debug("simple HTML")
    if a:context.text =~ '^\s\+<\/\w\+>$'
      return indent(pair_lnum)
    else
      return indent(pair_lnum) + s:sw()
    endif
  endif

  return -1
endfunction

function! elixir#indent#handle_top_of_file(context)
  if a:context.prev_nb_lnum == 0
    return 0
  else
    return -1
  end
endfunction

function! elixir#indent#handle_starts_with_string_continuation(context)
  if s:syntax_name(a:context.lnum, a:context.first_nb_col) =~ '\(String\|Comment\|CharList\)$'
    return -2
  else
    return -1
  end
endfunction

function! elixir#indent#handle_follow_prev_nb(context)
  return s:get_base_indent(a:context.prev_nb_lnum)
endfunction

" Given the line at `lnum`, returns the indent of the line that acts as the 'base indent'
" for this line. In particular it traverses backwards up things like pipelines
" to find the beginning of the expression. This is a loop rather than recursion
" because an expression can span more lines than 'maxfuncdepth' allows
function! s:get_base_indent(lnum)
  let lnum = a:lnum
  while lnum > 0
    let start_lnum = s:previous_expression_line(lnum)
    if start_lnum == lnum
      break
    endif
    let lnum = start_lnum
  endwhile
  return indent(lnum)
endfunction

" The line one step closer to the start of the expression that `lnum` is part of,
" or `lnum` itself if the expression starts there
function! s:previous_expression_line(lnum)
  let text = getline(a:lnum)
  let prev_nb_lnum = prevnonblank(a:lnum - 1)

  if s:_starts_with(text, s:binary_operator, a:lnum)
        \ || s:_starts_with(text, '|>', a:lnum)
        \ || s:_ends_with(getline(prev_nb_lnum), s:binary_operator, prev_nb_lnum)
    return prev_nb_lnum
  endif

  let data_structure_close = '\%(\]\|}\|)\)'
  if s:_ends_with(text, data_structure_close, a:lnum)
    call cursor(a:lnum, match(text, data_structure_close . '\s*$') + 1)
    return searchpair('\%(\[\|{\|(\)', '', data_structure_close, 'bnW')
  endif

  return a:lnum
endfunction

function! elixir#indent#handle_following_trailing_binary_operator(context)
  " `=~` is listed first so that it is not read as `=`
  let binary_operator = '\%(=\~\|' . s:binary_operator . '\)'

  if s:prev_ends_with(a:context, binary_operator)
    let operator = matchstr(a:context.prev_nb_text, binary_operator.'\ze\s*$')
    let earlier_lnum = prevnonblank(a:context.prev_nb_lnum - 1)
    if s:_ends_with(getline(earlier_lnum), '\V'.operator.'\m', earlier_lnum)
      return indent(a:context.prev_nb_lnum)
    endif
    return indent(a:context.prev_nb_lnum) + s:sw()
  else
    return -1
  endif
endfunction

function! elixir#indent#handle_starts_with_pipe(context)
  if s:starts_with(a:context, '|>')
    return s:indent_after_match_operator(a:context)
  else
    return -1
  endif
endfunction

function! elixir#indent#handle_starts_with_end(context)
  if s:starts_with(a:context, s:keyword('end'))
    let pair_lnum = searchpair(s:keyword('do\|fn'), '', s:keyword('end').'\zs', 'bnW', "line('.') == " . line('.') . " || elixir#indent#searchpair_back_skip()")
    return s:block_indent(pair_lnum)
  else
    return -1
  endif
endfunction

function! elixir#indent#handle_starts_with_binary_operator(context)
  if s:starts_with(a:context, s:binary_operator)
    return s:indent_after_match_operator(a:context)
  else
    return -1
  endif
endfunction

" The first of the consecutive lines ending in a comma that lead up to `lnum`, or
" 0 if there are too many to look through. Without a limit every line of a long
" list would walk back to its start, and reindenting it would take quadratic
" time. Past the limit the line simply follows the previous one
function! s:first_line_of_comma_run(lnum)
  let lnum = a:lnum
  for _ in range(g:elixir_indent_max_lookbehind)
    let prev_lnum = prevnonblank(lnum - 1)
    if !s:_ends_with(getline(prev_lnum), ',', prev_lnum)
      return lnum
    endif
    let lnum = prev_lnum
  endfor
  return 0
endfunction

function! elixir#indent#handle_continued_arguments(context)
  let prev = a:context.prev_nb_text

  " A tuple opened with its first element on the same line: the next element
  " lines up with that one
  if s:prev_ends_with(a:context, ',') && prev =~ '^\s*{[^}]*,\s*$'
    return indent(a:context.prev_nb_lnum) + strlen(matchstr(prev, '{\s*'))
  endif

  " Arguments of a call without parentheses align under the first one:
  "
  "   defstruct a: nil,
  "             b: nil
  if !s:prev_ends_with(a:context, ',') || s:starts_with(a:context, '[\]})]')
    return -1
  endif

  let lnum = s:first_line_of_comma_run(a:context.prev_nb_lnum)
  if lnum == 0
    return -1
  endif

  let text = getline(lnum)
  let call = matchstr(text, '^\s*[a-z_]\w*[?!]\=\s\+\ze[:"a-z_A-Z0-9]')
  let brackets_balanced = len(split(text, '[\[{(]', 1)) == len(split(text, '[\]})]', 1))
  if call != '' && call !~ '^\s*\%(with\|if\|unless\|for\|def\%(p\|macro\|macrop\)\=\)\s' && brackets_balanced
    return strdisplaywidth(call)
  endif

  return -1
endfunction

" To handle nested structures properly we need to find the innermost
" nested structure. For example, we might be in a function in a map in a
" function, etc... so we need to first figure out what the innermost structure
" is then forward execution to the proper handler
function! elixir#indent#handle_inside_block(context)
  " The `:` lookahead ignores keys like `if:`. It must not apply to brackets,
  " which are often followed by an atom, as in `{:ok, value}`
  let start_pattern = '\C\%(\%(\<with\>\|\<if\>\|\<case\>\|\<cond\>\|\<try\>\|\<receive\>\|\<fn\>\|\<quote\>\):\@!\|{\|\[\|(\)'
  let end_pattern = '\C\%(\<end\>\|\]\|}\|)\)'
  " A closing bracket lines up with its opening line, however far back that is
  let stopline = max([0, a:context.lnum - g:elixir_indent_max_lookbehind])
  if s:starts_with(a:context, '[\]})]')
    let stopline = 0
  endif
  " hack - handle do: better
  let block_info = searchpairpos(start_pattern, '', end_pattern, 'bnW', "line('.') == " . line('.') . " || elixir#indent#searchpair_back_skip() || getline(line('.')) =~ 'do:'", stopline)
  let block_start_lnum = block_info[0]
  call s:debug("block_start_lnum=" . block_start_lnum)
  let block_start_col = block_info[1]

  if s:is_stale_block(block_start_lnum, block_start_col, a:context, stopline)
    return -1
  endif

  if block_start_lnum != 0 || block_start_col != 0
    let block_text = getline(block_start_lnum)
    let block_start_char = block_text[block_start_col - 1]
    call s:debug("block_start_char=" . block_start_char)

    let never_match = ''
    let config = {
          \'f': {'aligned_clauses': s:keyword('end'), 'pattern_match_clauses': never_match},
          \'q': {'aligned_clauses': s:keyword('end'), 'pattern_match_clauses': never_match},
          \'c': {'aligned_clauses': s:keyword('end'), 'pattern_match_clauses': never_match},
          \'t': {'aligned_clauses': s:keyword('end\|catch\|rescue\|after\|else'), 'pattern_match_clauses': s:keyword('catch\|rescue\|else')},
          \'r': {'aligned_clauses': s:keyword('end\|after'), 'pattern_match_clauses': s:keyword('after')},
          \'i': {'aligned_clauses': s:keyword('end\|else'), 'pattern_match_clauses': never_match},
          \'[': {'aligned_clauses': ']', 'pattern_match_clauses': never_match},
          \'{': {'aligned_clauses': '}', 'pattern_match_clauses': never_match},
          \'(': {'aligned_clauses': ')', 'pattern_match_clauses': never_match}
          \}

    " if `with` clause...
    if block_start_char == 'w'
      call s:debug("testing s:handle_with")
      return s:handle_with(block_start_lnum, block_start_col, a:context)
    else
      let block_config = config[block_start_char]
      let offset = block_start_char =~ '[\[{(]' ? s:nested_argument_offset(block_text) : 0
      " if aligned clause (closing tag/`else` clause/etc...) then indent this
      " at the same level as the block open tag (e.g. `if`/`case`/etc...)
      if s:starts_with(a:context, block_config.aligned_clauses)
        call s:debug("clause")
        return indent(block_start_lnum) + offset
      else
        " An `if` has no `->` clauses, so any earlier `->` is from something nested
        if block_start_char == 'i'
          return indent(block_start_lnum) + s:sw()
        endif

        if block_config.pattern_match_clauses == never_match
          let relative_lnum = block_start_lnum
        else
          let clause_lnum = searchpair(block_config.pattern_match_clauses, '', '*', 'bnW', "line('.') == " . line('.') . " || elixir#indent#searchpair_back_skip()", block_start_lnum)
          call s:debug("clause_lum=" . clause_lnum)
          let relative_lnum = max([clause_lnum, block_start_lnum])
        end
        call s:debug("pattern matching relative to lnum " . relative_lnum)
        return s:do_handle_pattern_match_block(relative_lnum, a:context) + offset
      endif
    end
  else
    return -1
  end
endfunction

" The block search skips `do`, so the `end` of a nested `def ... do` can pair
" with a keyword instead. Matching every opener and closer tells us whether the
" block it found really is the closest one around the line
function! s:is_stale_block(lnum, col, context, stopline)
  if a:lnum == 0
    return 0
  endif

  let skip = "line('.') == " . a:context.lnum . " || elixir#indent#searchpair_back_skip()"
  let openers = s:keyword('do\|fn').'\|[\[{(]'
  let closers = s:keyword('end').'\|[\]})]'
  call cursor(a:context.lnum, 0)
  let [lnum, col] = searchpairpos(openers, '', closers, 'bnW', skip, a:stopline)
  if lnum == 0
    " Everything this far back has been closed, except that a `with` may not
    " have reached its `do` yet
    return strpart(getline(a:lnum), a:col - 1) !~ '^with\>'
  endif

  " Brackets and `fn` are openers themselves, so both searches must agree
  let block = strpart(getline(a:lnum), a:col - 1)
  if block =~ '^\%([\[{(]\|fn\>\)'
    return lnum != a:lnum || col != a:col
  endif

  " A keyword block owns the `do` on its own line, but no later `fn` or `do`.
  " The exception is a `with` whose `do` follows on a deeper line or by itself
  if strpart(getline(lnum), col - 1) =~ '^fn\>'
    return lnum > a:lnum || (lnum == a:lnum && col > a:col)
  endif
  let own_do = indent(lnum) > indent(a:lnum) || getline(lnum) =~ '^\s*do\s*$'
  return lnum > a:lnum && !(block =~ '^with\>' && own_do)
endfunction

function! s:handle_with(start_lnum, start_col, context)
  let block_info = searchpairpos('\C\%(\<with\>\|\<do\>\|\<else\>\)', '', s:keyword('end'), 'bnW', "line('.') == " . line('.') . " || elixir#indent#searchpair_back_skip()")
  let block_start_lnum = block_info[0]
  let block_start_col = block_info[1]

  let block_start_text = getline(block_start_lnum)
  let block_start_char = block_start_text[block_start_col - 1]

  if s:starts_with(a:context, s:keyword('do\|else\|end'))
    return indent(a:start_lnum)
  elseif block_start_char == 'w' || s:starts_with(a:context, '\C\(do\|else\):')
    return indent(a:start_lnum) + 5
  elseif s:_starts_with(block_start_text, '\C\(do\|else\):', a:start_lnum)
    return indent(block_start_lnum) + s:sw()
  else
    return s:do_handle_pattern_match_block(a:start_lnum, a:context)
  end
endfunction

function! s:do_handle_pattern_match_block(relative_line, context)
  let relative_indent = indent(a:relative_line)
  " hack!
  if a:context.text =~ '\(fn.*\)\@<!->'
    call s:debug("current line contains ->; assuming match definition")
    return relative_indent + s:sw()
  elseif search('\(fn.*\)\@<!->', 'bnW', a:relative_line) != 0
    call s:debug("a previous line contains ->; assuming match handler")
    return relative_indent + 2 * s:sw()
  else
    call s:debug("couldn't find any previous ->; assuming body text")
    return relative_indent + s:sw()
  end
endfunction

function! elixir#indent#handle_inside_generic_block(context)
  let pair_lnum = searchpair(s:keyword('do\|fn'), '', s:keyword('end'), 'bW', "line('.') == ".a:context.lnum." || s:is_string_or_comment(line('.'), col('.'))", max([0, a:context.lnum - g:elixir_indent_max_lookbehind]))
  if pair_lnum
    " TODO: @jbodah 2017-03-29: this should probably be the case in *all*
    " blocks
    if s:prev_ends_with(a:context, ',')
      return s:block_indent(pair_lnum) + 2 * s:sw()
    else
      return s:block_indent(pair_lnum) + s:sw()
    endif
  else
    return -1
  endif
endfunction
