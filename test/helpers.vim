" Assertions shared by the test files. Each takes the extension of the file to
" test with and the buffer contents as a list of lines.

function! s:Open(ext, lines) abort
  " With this name embedded templates load no host language syntax. Pass an
  " extension like 'html.heex' to get one.
  let l:file = '.fixture.' . a:ext
  %bwipeout!
  call writefile(a:lines, l:file)
  exe 'edit ' . l:file
endfunction

" Failures are added to v:errors, one string per failure, possibly multi-line

" Every line of the buffer, with each wrong one followed by what was expected
function! s:Diff(expected, actual) abort
  let l:out = []
  for l:i in range(max([len(a:expected), len(a:actual)]))
    let l:want = get(a:expected, l:i, v:null)
    let l:got = get(a:actual, l:i, v:null)
    if l:want is# l:got
      call add(l:out, printf('  %3d | %s', l:i + 1, l:got))
    else
      if l:got isnot v:null
        call add(l:out, printf('- %3d | %s', l:i + 1, l:got))
      endif
      if l:want isnot v:null
        call add(l:out, printf('+ %3d | %s', l:i + 1, l:want))
      endif
    endif
  endfor
  return l:out
endfunction

function! s:ReportBuffer(how, expected, actual) abort
  if a:expected !=# a:actual
    call add(v:errors, join([a:how . ' (- got, + expected)'] + s:Diff(a:expected, a:actual), "\n"))
  endif
endfunction

" Vim silently ignores an error in 'indentexpr' and the line often ends up where
" it was expected anyway. Calling the function directly lets errors through
function! s:CheckForErrors() abort
  if &indentexpr !~# '^elixir#indent('
    return
  endif
  for l:lnum in range(1, line('$'))
    call elixir#indent(l:lnum)
  endfor
endfunction

" The buffer after indenting already indented code with =
function! s:Reindented(ext, lines) abort
  call s:Open(a:ext, a:lines)
  silent normal! gg=G
  call s:CheckForErrors()
  return getline(1, '$')
endfunction

" The buffer after typing the code without any indentation
function! s:Typed(ext, lines) abort
  call s:Open(a:ext, [])
  exe "normal! i" . join(map(copy(a:lines), 'trim(v:val)'), "\<CR>") . "\<Esc>"
  return getline(1, '$')
endfunction

" Indenting from line lnum on with = must leave the code unchanged. For code whose
" first lines are not indented like mix format yet
function! AssertReindentFrom(ext, lines, lnum) abort
  call s:Open(a:ext, a:lines)
  exe 'silent normal! ' . a:lnum . 'G=G'
  call s:CheckForErrors()
  call s:ReportBuffer('reindented with = from line ' . a:lnum, a:lines, getline(1, '$'))
endfunction

" Indenting already indented code with = must leave it unchanged
function! AssertReindent(ext, lines) abort
  call s:ReportBuffer('reindented with =', a:lines, s:Reindented(a:ext, a:lines))
endfunction

" Both = and typing must produce the indented code
function! AssertIndent(ext, lines) abort
  let l:reindented = s:Reindented(a:ext, a:lines)
  let l:typed = s:Typed(a:ext, a:lines)
  if l:reindented ==# l:typed
    call s:ReportBuffer('reindented with = and typed', a:lines, l:typed)
  else
    call s:ReportBuffer('reindented with =', a:lines, l:reindented)
    call s:ReportBuffer('typed', a:lines, l:typed)
  endif
endfunction

" The syntax stack at the first match of pattern
function! s:SyntaxStack(ext, lines, pattern) abort
  call s:Open(a:ext, a:lines)
  call cursor(1, 1)
  " Without the c flag this skips a match on the very first character
  if !search(a:pattern)
    call add(v:errors, 'pattern not found: ' . a:pattern)
    return []
  endif
  return map(synstack(line('.'), col('.')), 'synIDattr(v:val, "name")')
endfunction

function! AssertSyntax(ext, lines, group, pattern) abort
  let l:stack = s:SyntaxStack(a:ext, a:lines, a:pattern)
  if index(l:stack, a:group) < 0
    call add(v:errors, printf('expected %s at /%s/, got %s', a:group, a:pattern, string(l:stack)))
  endif
endfunction

function! AssertNoSyntax(ext, lines, group, pattern) abort
  let l:stack = s:SyntaxStack(a:ext, a:lines, a:pattern)
  if index(l:stack, a:group) >= 0
    call add(v:errors, printf('expected no %s at /%s/, got %s', a:group, a:pattern, string(l:stack)))
  endif
endfunction

" Lines ending in "# fold" must form the fold that closes at the first of them
function! AssertFold(ext, lines) abort
  let l:marked = filter(range(1, len(a:lines)), 'a:lines[v:val - 1] =~# ''# fold\s*$''')
  call s:Open(a:ext, a:lines)
  setlocal foldmethod=syntax
  normal! zR
  call cursor(l:marked[0], 1)
  " Not finding a fold is reported below
  silent! normal! zc
  let l:got = [foldclosed(l:marked[0]), foldclosedend(l:marked[0])]
  if l:got != [l:marked[0], l:marked[-1]]
    let l:found = l:got[0] < 0 ? 'no fold' : printf('a fold over lines %d-%d', l:got[0], l:got[1])
    call add(v:errors, printf('expected a fold over lines %d-%d, got %s', l:marked[0], l:marked[-1], l:found))
  endif
endfunction

" Where % goes, starting from the first match of pattern
function! AssertJump(ext, lines, pattern, expected_line) abort
  call s:Open(a:ext, a:lines)
  call cursor(1, 1)
  call search(a:pattern, 'c')
  normal %
  if line('.') != a:expected_line
    call add(v:errors, printf('%% from /%s/: expected line %d, got %d', a:pattern, a:expected_line, line('.')))
  endif
endfunction

" Indenting line lnum must take less than limit milliseconds. Keep the limit
" far above the expected time, so that a slow machine does not fail the test
function! AssertIndentTime(ext, lines, lnum, limit) abort
  call s:Open(a:ext, a:lines)
  " The first call also pays for syntax highlighting, which is not counted
  call elixir#indent(a:lnum)
  let l:start = reltime()
  call elixir#indent(a:lnum)
  let l:ms = reltimefloat(reltime(l:start)) * 1000
  if l:ms > a:limit
    call add(v:errors, printf('indenting line %d took %.0f ms, over %d ms', a:lnum, l:ms, a:limit))
  endif
endfunction
