
"--------------------------
" mark - basic settings
"--------------------------

"ウインドウ分割を右と下に
set splitright
set splitbelow

"Escの2回押しでハイライト消去
nmap <ESC><ESC> ;nohlsearch<CR><ESC>

"改行で勝手にコメントが入らないように
autocmd FileType * setlocal formatoptions-=ro

"ヤンクとクリップボードの連携
set clipboard=unnamed,autoselect



"検索結果のハイライトをESC連打で消す
set hlsearch
noremap <Esc><Esc> :nohlsearch<CR><Esc>

"コロンセミコロン入れ変え
noremap ; :

"検索をファイルの先頭へループしない
set nowrapscan

"正規表現をvery magicに
nnoremap / /\v

" insert modeを抜けるときにauto indentをoffに
autocmd InsertLeave * set nopaste

".unファイルを作成しない
set noundofile



set imdisable        "IME OFF
set antialias        "アンチエイリアス
set number           "行番号表示
set nobackup         "バックアップなし
set visualbell t_vb= "ビープ音なし
set textwidth=0      "複数行にまたぐコードを改行しないように
set nowrapscan       " 検索をファイルの先頭へループしない
set colorcolumn=80
set background=dark
