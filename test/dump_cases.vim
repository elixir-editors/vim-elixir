" Writes the code of every Elixir indentation test to $CASES, one file per test.
" Used by bin/check_format. A test containing the comment "mix format: skip"
" is left out.
function! AssertIndent(ext, lines) abort
  if a:ext ==# 'ex'
    call writefile(a:lines, $CASES . '/' . g:case . '.ex')
  endif
endfunction

function! AssertReindent(ext, lines) abort
endfunction

function! AssertReindentFrom(ext, lines, lnum) abort
endfunction

function! AssertIndentTime(ext, lines, lnum, limit) abort
endfunction

for s:file in glob('test/indent/*_test.vim', 0, 1)
  exe 'source ' . fnameescape(s:file)
  for s:function in split(join(readfile(s:file), "\n"), '\nendfunction')
    let s:name = matchstr(s:function, 'function!\s\+\zsTest_\w\+')
    if s:name != '' && s:function !~# 'mix format: skip'
      let g:case = fnamemodify(s:file, ':t:r') . '-' . s:name
      call call(s:name, [])
    endif
  endfor
  for s:function in filter(map(readfile(s:file), 'matchstr(v:val, ''^function!\s\+\zsTest_\w\+'')'), '!empty(v:val)')
    exe 'delfunction ' . s:function
  endfor
endfor
qall!
