if !has_key(g:plugs, expand('<sfile>:t:r')) | finish | endif

" Reference the autoload variable directly: exists() does not trigger
" autoloading, so an exists() guard here would silently drop the defaults.
let g:sandwich#recipes = deepcopy(g:sandwich#default_recipes)

" Add spaces inside brackets when using {, [, or (
" Source: https://github.com/machakann/vim-sandwich/wiki/Bracket-with-spaces
let g:sandwich#recipes += [
      \   {'buns': ['{ ', ' }'], 'nesting': 1, 'match_syntax': 1, 'kind': ['add', 'replace'], 'action': ['add'], 'input': ['{']},
      \   {'buns': ['[ ', ' ]'], 'nesting': 1, 'match_syntax': 1, 'kind': ['add', 'replace'], 'action': ['add'], 'input': ['[']},
      \   {'buns': ['( ', ' )'], 'nesting': 1, 'match_syntax': 1, 'kind': ['add', 'replace'], 'action': ['add'], 'input': ['(']},
      \   {'buns': ['{\s*', '\s*}'],   'nesting': 1, 'regex': 1, 'match_syntax': 1, 'kind': ['delete', 'replace', 'textobj'], 'action': ['delete'], 'input': ['{']},
      \   {'buns': ['\[\s*', '\s*\]'], 'nesting': 1, 'regex': 1, 'match_syntax': 1, 'kind': ['delete', 'replace', 'textobj'], 'action': ['delete'], 'input': ['[']},
      \   {'buns': ['(\s*', '\s*)'],   'nesting': 1, 'regex': 1, 'match_syntax': 1, 'kind': ['delete', 'replace', 'textobj'], 'action': ['delete'], 'input': ['(']},
      \ ]

" Ruby / JavaScript recipes
" https://evantravers.com/articles/2019/08/27/adding-ruby-and-elixir-mappings-for-vim-sandwich/
let g:sandwich#recipes += [
      \   {
      \     'buns'        : 'SandwichRubyMethodInput()',
      \     'filetype'    : ['ruby'],
      \     'kind'        : ['add', 'replace'],
      \     'action'      : ['add'],
      \     'input'       : ['m'],
      \     'listexpr'    : 1,
      \     'nesting'     : 1,
      \   },
      \   {
      \     'buns'        : ['#{', '}'],
      \     'filetype'    : ['ruby'],
      \     'kind'        : ['add', 'replace'],
      \     'action'      : ['add'],
      \     'input'       : ['s'],
      \     'nesting'     : 1,
      \   },
      \   {
      \     'buns'        : ['${', '}'],
      \     'filetype'    : ['javascript', 'javascriptreact'],
      \     'kind'        : ['add', 'replace'],
      \     'action'      : ['add'],
      \     'input'       : ['s'],
      \     'nesting'     : 1,
      \   },
      \   {
      \     'buns'        : 'SandwichRubyArrayInput()',
      \     'filetype'    : ['ruby'],
      \     'kind'        : ['add', 'replace'],
      \     'action'      : ['add'],
      \     'input'       : ['a'],
      \     'listexpr'    : 1,
      \     'nesting'     : 1,
      \   },
      \ ]

" Wrap in a method definition
" example: on the text `args`, press saiwm, then type `some_method`<CR>
function! SandwichRubyMethodInput() abort
  let name = input('Method: ')
  if name ==# '' | throw 'OperatorSandwichCancel' | endif
  return ['def ' . name . '(', ")\rend"]
endfunction

" Wrap in a percent literal: enter w, i, or whatever
" example: on the text `a b c`, press saa, then type `w`<CR> -> %w(a b c)
function! SandwichRubyArrayInput() abort
  let type = input('Array type: ')
  if type ==# '' | throw 'OperatorSandwichCancel' | endif
  return ['%' . type . '(', ')']
endfunction
