" Vim's HEEx ftplugin only matches HTML pairs, so add the Elixir block pairs
" to let % jump between do, else and end
if exists('loaded_matchit') && exists('b:match_words')
  let b:match_words = '\:\@<!\<\%(do\|fn\)\:\@!\>' .
        \ ':\<\%(else\|elsif\|catch\|after\|rescue\)\:\@!\>' .
        \ ':\:\@<!\<end\>,' . b:match_words
endif
