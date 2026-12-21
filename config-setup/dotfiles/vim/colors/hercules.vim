" hercules.vim — amber monochrome, old-terminal style
" Install: ~/.vim/colors/hercules.vim
" Enable:  colorscheme hercules

set background=dark
highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'hercules'

" Palette — four brightness levels of amber, nothing else
"   bright : #ffb000   (classic amber phosphor)
"   normal : #e08800
"   dim    : #a06000
"   faint  : #5c3800
"   bg     : #000000

" ---- Core UI ---------------------------------------------------------------
hi Normal        guifg=#e08800 guibg=#000000 ctermfg=208 ctermbg=16
hi Cursor        guifg=#000000 guibg=#ffb000 ctermfg=16  ctermbg=214
hi CursorLine    guibg=#1a0f00 cterm=NONE ctermbg=233
hi CursorLineNr  guifg=#ffb000 guibg=#1a0f00 gui=bold ctermfg=214 cterm=bold
hi LineNr        guifg=#a06000 ctermfg=130
hi NonText       guifg=#5c3800 ctermfg=94
hi SpecialKey    guifg=#5c3800 ctermfg=94
hi EndOfBuffer   guifg=#5c3800 ctermfg=94
hi VertSplit     guifg=#a06000 guibg=#000000 ctermfg=130 ctermbg=16
hi StatusLine    guifg=#000000 guibg=#e08800 gui=bold ctermfg=16 ctermbg=208 cterm=bold
hi StatusLineNC  guifg=#000000 guibg=#a06000 gui=NONE ctermfg=16 ctermbg=130 cterm=NONE
hi TabLine       guifg=#a06000 guibg=#1a0f00 ctermfg=130 ctermbg=233
hi TabLineSel    guifg=#000000 guibg=#e08800 ctermfg=16 ctermbg=208
hi TabLineFill   guibg=#000000 ctermbg=16
hi Visual        guifg=#000000 guibg=#e08800 ctermfg=16 ctermbg=208
hi Search        guifg=#000000 guibg=#ffb000 ctermfg=16 ctermbg=214
hi IncSearch     guifg=#000000 guibg=#ffb000 gui=bold ctermfg=16 ctermbg=214 cterm=bold
hi MatchParen    guifg=#000000 guibg=#ffb000 gui=bold ctermfg=16 ctermbg=214 cterm=bold
hi Pmenu         guifg=#e08800 guibg=#1a0f00 ctermfg=208 ctermbg=233
hi PmenuSel      guifg=#000000 guibg=#e08800 ctermfg=16 ctermbg=208
hi PmenuSbar     guibg=#1a0f00 ctermbg=233
hi PmenuThumb    guibg=#a06000 ctermbg=130
hi WildMenu      guifg=#000000 guibg=#ffb000 ctermfg=16 ctermbg=214
hi Folded        guifg=#a06000 guibg=#1a0f00 ctermfg=130 ctermbg=233
hi FoldColumn    guifg=#a06000 guibg=#000000 ctermfg=130 ctermbg=16
hi SignColumn    guibg=#000000 ctermbg=16
hi ColorColumn   guibg=#1a0f00 ctermbg=233
hi Directory     guifg=#ffb000 ctermfg=214
hi Title         guifg=#ffb000 gui=bold ctermfg=214 cterm=bold
hi ErrorMsg      guifg=#000000 guibg=#ffb000 gui=bold ctermfg=16 ctermbg=214 cterm=bold
hi WarningMsg    guifg=#ffb000 gui=bold ctermfg=214 cterm=bold
hi MoreMsg       guifg=#e08800 ctermfg=208
hi ModeMsg       guifg=#e08800 gui=bold ctermfg=208 cterm=bold
hi Question      guifg=#ffb000 ctermfg=214

" ---- Syntax — monochrome discipline: only brightness + bold/italic --------
hi Comment       guifg=#a06000 gui=italic ctermfg=130 cterm=italic
hi Constant      guifg=#ffb000 ctermfg=214
hi String        guifg=#ffb000 ctermfg=214
hi Character     guifg=#ffb000 ctermfg=214
hi Number        guifg=#ffb000 ctermfg=214
hi Boolean       guifg=#ffb000 ctermfg=214
hi Identifier    guifg=#e08800 ctermfg=208
hi Function      guifg=#ffb000 gui=bold ctermfg=214 cterm=bold
hi Statement     guifg=#e08800 gui=bold ctermfg=208 cterm=bold
hi Keyword       guifg=#e08800 gui=bold ctermfg=208 cterm=bold
hi Operator      guifg=#e08800 ctermfg=208
hi PreProc       guifg=#e08800 gui=bold ctermfg=208 cterm=bold
hi Type          guifg=#e08800 gui=bold ctermfg=208 cterm=bold
hi Special       guifg=#ffb000 ctermfg=214
hi Delimiter     guifg=#e08800 ctermfg=208
hi Underlined    guifg=#ffb000 gui=underline ctermfg=214 cterm=underline
hi Todo          guifg=#000000 guibg=#ffb000 gui=bold ctermfg=16 ctermbg=214 cterm=bold
hi Error         guifg=#000000 guibg=#ffb000 gui=bold ctermfg=16 ctermbg=214 cterm=bold
hi Ignore        guifg=#5c3800 ctermfg=94

" ---- Diff ------------------------------------------------------------------
hi DiffAdd       guifg=#ffb000 guibg=#1a0f00 ctermfg=214 ctermbg=233
hi DiffChange    guibg=#1a0f00 ctermbg=233
hi DiffText      guifg=#000000 guibg=#e08800 ctermfg=16 ctermbg=208
hi DiffDelete    guifg=#5c3800 guibg=#000000 ctermfg=94 ctermbg=16

" ---- Spell -----------------------------------------------------------------
hi SpellBad      gui=undercurl guisp=#ffb000 cterm=underline
hi SpellCap      gui=undercurl guisp=#e08800 cterm=underline
hi SpellRare     gui=undercurl guisp=#a06000 cterm=underline
hi SpellLocal    gui=undercurl guisp=#a06000 cterm=underline
