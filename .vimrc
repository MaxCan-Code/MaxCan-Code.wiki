unlet! skip_defaults_vim
ru defaults.vim

" se wmnu
" se sc
" se syn=ON
" se spell!
" se ofu=

au FileType help se cul
au FileType help se rnu
au FileType help se nu

se cul
se rnu
se nu

se pa+=**

" cl / cc
nn s <NOP>
nn S <NOP>
" dl / dh
nn x <NOP>
nn X <NOP>
" A<CR> / I<CR>
nn O <NOP>
nn o <NOP>

nn : q:

let g:hardtime_default_on = 1
let g:hardtime_timeout = 5000
hi link illuminatedWord Visual
au BufNewFile,BufRead *.org setf dotoo

" from https://github.com/tpenguinltg/vim-closing-brackets/blob/master/plugin/vim-closing-brackets.vim
ino ( ()<Left>
ino [ []<Left>
ino { {}<Left>
ino " ""<Left>
ino ' ''<Left>
ino ` ``<Left>
ino $ $$<Left>

let g:netrw_banner = 0
let g:netrw_liststyle = 3
" se pvp=height:10,width:60

" https://github.com/vim/vim/issues/4738#issuecomment-714609892
if has('macunix')
  function! OpenURLUnderCursor()
    let s:uri = matchstr(getline('.'), '[a-z]*:\/\/[^ >,;()]*')
    let s:uri = shellescape(s:uri, 1)
    if s:uri != ''
      silent exec "!open '".s:uri."'"
      :redraw!
    endif
  endfunction
  nnoremap gx :call OpenURLUnderCursor()<CR>
endif

