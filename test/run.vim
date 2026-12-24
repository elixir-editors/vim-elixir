" Runs every Test_* function in test/**/*_test.vim. Use bin/test to run it.
" $TEST_FILTER limits the run to "file function" names matching that pattern.

let s:root = fnamemodify(resolve(expand('<sfile>:p')), ':h:h')
exe 'set runtimepath^=' . fnameescape(s:root)
exe 'set runtimepath+=' . fnameescape(s:root . '/after')
set nocompatible hidden noswapfile
" Catch patterns that forget to specify case sensitivity
set ignorecase
filetype plugin indent on
syntax enable
packadd matchit

" Disable automatic comment continuation
augroup vim_elixir_test
  autocmd!
  autocmd FileType * setlocal formatoptions-=c formatoptions-=r formatoptions-=o
augroup END

exe 'source ' . fnameescape(s:root . '/test/helpers.vim')

let s:tmp = tempname()
call mkdir(s:tmp, 'p')
exe 'cd ' . fnameescape(s:tmp)

let s:report = []
let s:counts = {'passed': 0, 'failed': 0, 'skipped': 0}

function! s:Run(file) abort
  let l:name = a:file[len(s:root) + 1 :]
  exe 'source ' . fnameescape(a:file)
  " Test_ functions are run, Xtest_ functions are reported as skipped
  let l:functions = filter(map(readfile(a:file),
        \ 'matchstr(v:val, ''^function!\s\+\zsX\=[Tt]est_\w\+'')'), '!empty(v:val)')

  for l:function in l:functions
    if (l:name . ' ' . l:function) !~# $TEST_FILTER
      continue
    endif
    if l:function =~# '^X'
      let s:counts.skipped += 1
    else
      let v:errors = []
      try
        call call(l:function, [])
      catch
        call add(v:errors, v:exception . ' at ' . v:throwpoint)
      endtry
      if empty(v:errors)
        let s:counts.passed += 1
      else
        let s:counts.failed += 1
        let l:line = match(readfile(a:file), '^function!\s\+' . l:function . '(') + 1
        call add(s:report, printf('FAIL %s:%d %s', l:name, l:line, l:function))
        for l:error in v:errors
          call extend(s:report, map(split(l:error, "\n"), '"  " . v:val'))
        endfor
        call add(s:report, '')
      endif
    endif
    exe 'delfunction ' . l:function
  endfor
endfunction

try
  for s:file in sort(glob(s:root . '/test/**/*_test.vim', 0, 1))
    call s:Run(s:file)
  endfor
  call add(s:report, printf('%d passed, %d failed, %d skipped',
        \ s:counts.passed, s:counts.failed, s:counts.skipped))
catch
  call add(s:report, 'runner error: ' . v:exception . ' at ' . v:throwpoint)
  let s:counts.failed += 1
endtry

call writefile(s:report, $TEST_REPORT)
call delete(s:tmp, 'rf')
if s:counts.failed || s:counts.passed == 0
  cquit!
endif
qall!
