-- jeff-dean-dark: stock GNU Emacs on a dark background (Jeff Dean writes code in Emacs).
-- Colors are Emacs's built-in face defaults for `(background dark)`, untouched.
-- Like font-lock, calls, numbers, operators and plain identifiers stay in the default color.
vim.cmd("hi clear")
vim.o.background = "dark"
vim.g.colors_name = "jeff-dean-dark"

local e = {
  fg = "#ffffff", bg = "#000000",
  keyword = "#00ffff", -- Cyan1
  string = "#ffa07a", -- LightSalmon
  comment = "#ff7f24", -- chocolate1
  func = "#87cefa", -- LightSkyBlue (font-lock-function-name-face)
  builtin = "#b0c4de", -- LightSteelBlue
  type = "#98fb98", -- PaleGreen
  constant = "#7fffd4", -- Aquamarine
  variable = "#eedd82", -- LightGoldenrod
  error = "#ffc0cb", -- Pink
  warning = "#ff8c00", -- DarkOrange
  success = "#00ff00", -- Green1
  region = "#0000cd", -- blue3
  hl_line = "#556b2f", -- darkolivegreen (highlight)
  shadow = "#b3b3b3", -- grey70
  mode_line = "#bfbfbf", -- grey75
  mode_line_nc = "#4d4d4d", -- grey30
  fringe = "#1a1a1a", -- grey10
  isearch_fg = "#8b2323", isearch_bg = "#ee799f", -- brown4 on palevioletred2
  lazy = "#668b8b", -- paleturquoise4
  paren = "#4f94cd", -- steelblue3
}

local groups = {
  Normal = { fg = e.fg, bg = e.bg },
  NormalFloat = { fg = e.fg, bg = e.fringe },
  FloatBorder = { fg = e.mode_line_nc, bg = e.fringe },
  Cursor = { fg = e.bg, bg = e.fg },
  CursorLine = { bg = e.hl_line },
  CursorColumn = { bg = e.hl_line },
  ColorColumn = { bg = e.fringe },
  Visual = { bg = e.region },
  LineNr = { fg = e.shadow },
  CursorLineNr = { fg = e.shadow, bg = e.hl_line },
  SignColumn = { bg = e.fringe },
  FoldColumn = { fg = e.shadow, bg = e.fringe },
  Folded = { fg = e.shadow },
  StatusLine = { fg = e.bg, bg = e.mode_line },
  StatusLineNC = { fg = "#cccccc", bg = e.mode_line_nc },
  WinSeparator = { fg = e.mode_line_nc },
  TabLine = { fg = e.bg, bg = e.mode_line },
  TabLineSel = { fg = e.bg, bg = "#d9d9d9", bold = true },
  TabLineFill = { bg = "#d9d9d9" },
  Pmenu = { fg = e.fg, bg = "#333333" },
  PmenuSel = { fg = e.fg, bg = e.region },
  PmenuSbar = { bg = "#333333" },
  PmenuThumb = { bg = e.shadow },
  Search = { bg = e.lazy },
  CurSearch = { fg = e.isearch_fg, bg = e.isearch_bg },
  IncSearch = { fg = e.isearch_fg, bg = e.isearch_bg },
  MatchParen = { bg = e.paren },
  NonText = { fg = e.mode_line_nc },
  Whitespace = { fg = e.mode_line_nc },
  SpecialKey = { fg = e.mode_line_nc },
  Directory = { fg = e.func },
  Title = { bold = true },
  ErrorMsg = { fg = e.error, bold = true },
  WarningMsg = { fg = e.warning, bold = true },
  MoreMsg = { fg = e.keyword },
  Question = { fg = e.keyword },
  ModeMsg = { bold = true },
  Underlined = { fg = e.keyword, underline = true },
  Todo = { fg = e.error, bold = true },
  Error = { fg = e.error, bold = true },

  DiagnosticError = { fg = e.error },
  DiagnosticWarn = { fg = e.warning },
  DiagnosticInfo = { fg = e.keyword },
  DiagnosticHint = { fg = e.success },
  DiagnosticOk = { fg = e.success },
  DiagnosticUnderlineError = { sp = e.error, undercurl = true },
  DiagnosticUnderlineWarn = { sp = e.warning, undercurl = true },
  DiagnosticUnderlineInfo = { sp = e.keyword, undercurl = true },
  DiagnosticUnderlineHint = { sp = e.success, undercurl = true },

  DiffAdd = { bg = "#335533" },
  DiffDelete = { bg = "#553333" },
  DiffChange = { bg = "#333355" },
  DiffText = { bg = "#444488" },
  Added = { fg = e.type },
  Changed = { fg = e.variable },
  Removed = { fg = e.error },

  -- font-lock faces
  Comment = { fg = e.comment },
  String = { fg = e.string },
  Character = { fg = e.string },
  Keyword = { fg = e.keyword },
  Statement = { fg = e.keyword },
  Conditional = { fg = e.keyword },
  Repeat = { fg = e.keyword },
  Label = { fg = e.keyword },
  Exception = { fg = e.keyword },
  Function = { fg = e.func },
  Type = { fg = e.type },
  StorageClass = { fg = e.keyword },
  Structure = { fg = e.keyword },
  Typedef = { fg = e.keyword },
  Constant = { fg = e.constant },
  Boolean = { fg = e.constant },
  Number = {},
  Float = {},
  Identifier = {},
  Operator = {},
  Delimiter = {},
  Special = {},
  SpecialChar = {},
  PreProc = { fg = e.builtin },
  Include = { fg = e.builtin },
  Define = { fg = e.builtin },
  Macro = { fg = e.builtin },
  PreCondit = { fg = e.builtin },

  -- treesitter, mapped to the face font-lock would use
  ["@comment.documentation"] = { fg = e.string }, -- font-lock-doc-face
  ["@function.call"] = {},
  ["@function.method.call"] = {},
  ["@function.builtin"] = { fg = e.builtin },
  ["@function.macro"] = { fg = e.builtin },
  ["@constant"] = {},
  ["@constant.builtin"] = { fg = e.constant },
  ["@variable"] = {},
  ["@variable.builtin"] = { fg = e.builtin },
  ["@variable.member"] = {},
  ["@property"] = {},
  ["@constructor"] = {},
  ["@module"] = {},
  ["@keyword.directive"] = { fg = e.builtin },
  ["@keyword.import"] = { fg = e.builtin },
  ["@attribute"] = { fg = e.builtin },
  ["@tag"] = { fg = e.func },
  ["@tag.attribute"] = { fg = e.variable },
  ["@markup.heading"] = { bold = true },
  ["@markup.strong"] = { bold = true },
  ["@markup.italic"] = { italic = true },
  ["@markup.link.url"] = { fg = e.keyword, underline = true },
  ["@markup.raw"] = { fg = e.constant },
}

for name, spec in pairs(groups) do
  vim.api.nvim_set_hl(0, name, spec)
end
