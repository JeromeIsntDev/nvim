-- Custom colour scheme. Change the palette, or any group below, then run :colorscheme custom
-- See :help highlight-groups for the full list of groups you can set.

local c = {
  bg      = 'NONE',     -- 'NONE' keeps the terminal background (transparent)
  bg_alt  = '#2a2e38',  -- cursor line, popup selection, status line
  fg      = '#d4d4d4',
  dim     = '#6b7080',  -- comments, line numbers
  red     = '#e06c75',
  orange  = '#d19a66',
  yellow  = '#e5c07b',
  green   = '#98c379',
  cyan    = '#56b6c2',
  blue    = '#61afef',
  purple  = '#c678dd',
  white   = '#eeeeee',
}

vim.cmd('highlight clear')
vim.g.colors_name = 'custom'

local function hl(group, opts) vim.api.nvim_set_hl(0, group, opts) end

-- Editor
hl('Normal',       { fg = c.fg, bg = c.bg })
hl('NormalFloat',  { fg = c.fg, bg = c.bg })
hl('FloatBorder',  { fg = c.dim, bg = c.bg })
hl('LineNr',       { fg = c.dim })
hl('CursorLineNr', { fg = c.blue, bold = true })
hl('CursorLine',   { bg = c.bg_alt })
hl('Visual',       { bg = '#3e4452' })
hl('Search',       { fg = '#000000', bg = c.yellow })
hl('IncSearch',    { fg = '#000000', bg = c.orange })
hl('MatchParen',   { fg = c.orange, bold = true })
hl('NonText',      { fg = '#3e4452' })
hl('Whitespace',   { fg = '#3e4452' })
hl('StatusLine',   { fg = c.fg, bg = c.bg_alt })
hl('StatusLineNC', { fg = c.dim, bg = c.bg_alt })
hl('WinSeparator', { fg = c.bg_alt })
hl('Pmenu',        { fg = c.fg, bg = c.bg })
hl('PmenuSel',     { fg = c.fg, bg = c.bg_alt, bold = true })

-- Syntax (tree-sitter groups such as @keyword link to these by default)
hl('Comment',      { fg = c.dim, italic = true })
hl('Constant',     { fg = c.orange })
hl('String',       { fg = c.green })
hl('Character',    { fg = c.green })
hl('Number',       { fg = c.orange })
hl('Identifier',   { fg = c.fg })
hl('Function',     { fg = c.blue })
hl('Statement',    { fg = c.purple })
hl('Keyword',      { fg = c.purple })
hl('Operator',     { fg = c.cyan })
hl('PreProc',      { fg = c.yellow })
hl('Type',         { fg = c.yellow })
hl('Special',      { fg = c.cyan })
hl('Delimiter',    { fg = c.fg })
hl('Error',        { fg = c.red })
hl('Todo',         { fg = c.purple, bold = true })

-- Diagnostics (LSP)
hl('DiagnosticError', { fg = c.red })
hl('DiagnosticWarn',  { fg = c.yellow })
hl('DiagnosticInfo',  { fg = c.blue })
hl('DiagnosticHint',  { fg = c.cyan })
