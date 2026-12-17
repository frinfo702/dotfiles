-- mitchell-hashimoto-dark: Mitchell Hashimoto's Vim setup (github.com/mitchellh/vim-misc, `colorscheme onehalfdark`).
-- Port of One Half Dark by Son A. Pham (github.com/sonph/onehalf), MIT License.
-- Same groups as his colors/onehalfdark.vim; anything it leaves out keeps nvim's defaults,
-- so treesitter captures fall back to these legacy groups exactly as they do for him.
vim.cmd("hi clear")
vim.o.background = "dark"
vim.g.colors_name = "mitchell-hashimoto-dark"

local c = {
  black = "#282c34", red = "#e06c75", green = "#98c379", yellow = "#e5c07b",
  blue = "#61afef", purple = "#c678dd", cyan = "#56b6c2", white = "#dcdfe4",
  comment = "#5c6370", gutter_fg = "#919baa", non_text = "#373c45",
  cursor_line = "#313640", selection = "#474e5d",
}
local fg, bg = c.white, c.black

-- group = { fg, bg, attr }
local groups = {
  Normal = { fg, bg },
  Cursor = { bg, c.blue },
  CursorColumn = { nil, c.cursor_line },
  CursorLine = { nil, c.cursor_line },
  LineNr = { c.gutter_fg, bg },
  CursorLineNr = { fg },
  DiffAdd = { c.green },
  DiffChange = { c.yellow },
  DiffDelete = { c.red },
  DiffText = { c.blue },
  IncSearch = { bg, c.yellow },
  Search = { bg, c.yellow },
  ErrorMsg = { fg },
  ModeMsg = { fg },
  MoreMsg = { fg },
  WarningMsg = { c.red },
  Question = { c.purple },
  Pmenu = { bg, fg },
  PmenuSel = { fg, c.blue },
  PmenuSbar = { nil, c.selection },
  PmenuThumb = { nil, fg },
  SpellBad = { c.red },
  SpellCap = { c.yellow },
  SpellLocal = { c.yellow },
  SpellRare = { c.yellow },
  StatusLine = { c.blue, c.cursor_line },
  StatusLineNC = { c.comment, c.cursor_line },
  TabLine = { c.comment, c.cursor_line },
  TabLineFill = { c.comment, c.cursor_line },
  TabLineSel = { fg, bg },
  Visual = { nil, c.selection },
  VisualNOS = { nil, c.selection },
  ColorColumn = { nil, c.cursor_line },
  Conceal = { fg },
  Directory = { c.blue },
  VertSplit = { c.cursor_line, c.cursor_line },
  WinSeparator = { c.comment },
  Folded = { fg },
  FoldColumn = { fg },
  SignColumn = { fg },
  MatchParen = { c.blue, nil, "underline" },
  SpecialKey = { fg },
  Title = { c.green },
  WildMenu = { fg },
  Whitespace = { c.non_text },
  NonText = { c.non_text },
  Comment = { c.comment, nil, "italic" },
  Constant = { c.cyan },
  String = { c.green },
  Character = { c.green },
  Number = { c.yellow },
  Boolean = { c.yellow },
  Float = { c.yellow },
  Identifier = { c.red },
  Function = { c.blue },
  Statement = { c.purple },
  Conditional = { c.purple },
  Repeat = { c.purple },
  Label = { c.purple },
  Operator = { fg },
  Keyword = { c.red },
  Exception = { c.purple },
  PreProc = { c.yellow },
  Include = { c.purple },
  Define = { c.purple },
  Macro = { c.purple },
  PreCondit = { c.yellow },
  Type = { c.yellow },
  StorageClass = { c.yellow },
  Structure = { c.yellow },
  Typedef = { c.yellow },
  Special = { c.blue },
  SpecialChar = { fg },
  Tag = { fg },
  Delimiter = { fg },
  SpecialComment = { fg },
  Debug = { fg },
  Underlined = { fg },
  Ignore = { fg },
  Error = { c.red, bg },
  Todo = { c.purple },
  diffAdded = { c.green },
  diffRemoved = { c.red },
  TreesitterContext = { c.gutter_fg, bg },
  TreesitterContextBottom = { nil, nil, "underline" },
  TreesitterContextLineNumber = { fg, bg },
  TreesitterContextLineNumberBottom = { nil, nil, "underline" },
}

for name, g in pairs(groups) do
  local spec = { fg = g[1], bg = g[2] }
  if g[3] then
    spec[g[3]] = true
  end
  vim.api.nvim_set_hl(0, name, spec)
end

for i, color in ipairs({ c.black, c.red, c.green, c.yellow, c.blue, c.purple, c.cyan, c.white }) do
  vim.g["terminal_color_" .. (i - 1)] = color
  vim.g["terminal_color_" .. (i + 7)] = color
end
