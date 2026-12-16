local M = {}

function M.apply()
  if vim.g.colors_name ~= "rose-pine" or vim.o.background ~= "light" then
    return
  end

  -- Match Zed's Omarchy Light colors without changing the dark variants.
  local p = require("rose-pine.palette")
  local gold = "#a47c35"
  local highlights = {
    Normal = { fg = p.text },
    NormalNC = { fg = p.text },
    NormalFloat = { fg = p.text },
    LineNr = { fg = p.muted },
    CursorLineNr = { fg = gold },
    FloatBorder = { fg = p.foam },
    Pmenu = { fg = p.text },
    PmenuSel = { fg = p.text, bg = p.highlight_med },
    StatusLine = { fg = p.text, bg = p.base },
    StatusLineNC = { fg = p.muted, bg = p.base },
    TabLine = { fg = p.muted, bg = p.base },
    TabLineFill = { bg = p.base },
    TabLineSel = { fg = p.text, bg = p.overlay },

    Comment = { fg = "#6e6a86", italic = true },
    Boolean = { fg = p.gold },
    Constant = { fg = p.gold },
    Number = { fg = p.iris },
    Float = { fg = p.iris },
    String = { fg = p.leaf },
    Character = { fg = p.rose },
    Function = { fg = p.pine, bold = true },
    Identifier = { fg = p.text },
    Keyword = { fg = p.love, italic = true },
    Statement = { fg = p.love, italic = true },
    Conditional = { fg = p.love, italic = true },
    Repeat = { fg = p.love, italic = true },
    Exception = { fg = p.love, italic = true },
    Include = { fg = p.love, italic = true },
    PreProc = { fg = p.love, italic = true },
    Define = { fg = p.love, italic = true },
    StorageClass = { fg = p.love, italic = true },
    Operator = { fg = p.love },
    Label = { fg = p.iris },
    Type = { fg = p.iris },
    Structure = { fg = p.iris },
    Tag = { fg = p.love },
    Delimiter = { fg = p.subtle },
    Title = { fg = p.pine, bold = true },

    ["@comment"] = { fg = "#6e6a86", italic = true },
    ["@comment.documentation"] = { fg = p.subtle, italic = true },
    ["@variable"] = { fg = p.text, italic = false },
    ["@variable.builtin"] = { fg = gold },
    ["@variable.parameter"] = { fg = p.text, italic = true },
    ["@variable.parameter.builtin"] = { fg = p.text, italic = true },
    ["@variable.member"] = { fg = p.iris },
    ["@parameter"] = { fg = p.text, italic = true },
    ["@field"] = { fg = p.iris },
    ["@property"] = { fg = p.iris },
    ["@module"] = { fg = p.love },
    ["@module.builtin"] = { fg = p.love },
    ["@namespace"] = { fg = p.love },
    ["@string"] = { fg = p.leaf },
    ["@string.documentation"] = { fg = p.leaf },
    ["@string.regexp"] = { fg = gold },
    ["@string.escape"] = { fg = p.rose },
    ["@string.special"] = { fg = p.leaf },
    ["@string.special.url"] = { fg = p.pine },
    ["@type"] = { fg = p.iris },
    ["@type.builtin"] = { fg = p.iris },
    ["@type.definition"] = { fg = p.iris },
    ["@class"] = { fg = p.iris },
    ["@interface"] = { fg = p.iris },
    ["@attribute"] = { fg = p.iris },
    ["@attribute.builtin"] = { fg = p.iris },
    ["@function"] = { fg = p.pine, bold = true },
    ["@function.call"] = { fg = p.pine },
    ["@function.builtin"] = { fg = gold },
    ["@function.method"] = { fg = p.pine },
    ["@function.method.call"] = { fg = p.pine },
    ["@constructor"] = { fg = p.rose },
    ["@keyword"] = { fg = p.love, italic = true },
    ["@keyword.import"] = { fg = p.love, italic = true },
    ["@keyword.directive"] = { fg = p.love, italic = true },
    ["@keyword.directive.define"] = { fg = p.love, italic = true },
    ["@keyword.storage"] = { fg = p.love, italic = true },
    ["@keyword.operator"] = { fg = p.love, italic = true },
    ["@keyword.debug"] = { fg = p.love, italic = true },
    ["@punctuation.bracket"] = { fg = "#6e6a86" },
    ["@punctuation.delimiter"] = { fg = p.subtle },
    ["@markup.italic"] = { fg = p.iris, italic = true },
    ["@markup.strong"] = { fg = p.love, bold = true },
    ["@markup.heading"] = { fg = p.pine, bold = true },
    ["@markup.link"] = { fg = p.pine },
    ["@markup.link.url"] = { fg = p.pine },
    ["@markup.raw"] = { fg = p.leaf },

    -- Semantic tokens otherwise override several Tree-sitter colors.
    ["@lsp.type.class"] = { link = "@type" },
    ["@lsp.type.struct"] = { link = "@type" },
    ["@lsp.type.interface"] = { link = "@type" },
    ["@lsp.type.enum"] = { link = "@type" },
    ["@lsp.type.enumMember"] = { link = "@constant" },
    ["@lsp.type.type"] = { link = "@type" },
    ["@lsp.type.typeParameter"] = { link = "@type" },
    ["@lsp.type.function"] = { link = "@function" },
    ["@lsp.type.method"] = { link = "@function.method" },
    ["@lsp.type.namespace"] = { link = "@module" },
    ["@lsp.type.namespace.python"] = { link = "@module" },
    ["@lsp.type.parameter"] = { link = "@variable.parameter" },
    ["@lsp.type.property"] = { link = "@property" },

    DiagnosticInfo = { fg = p.pine },
    DiagnosticHint = { fg = p.foam },
    DiagnosticUnderlineInfo = { sp = p.pine },
    DiagnosticUnderlineHint = { sp = p.foam },
    DiagnosticVirtualTextInfo = { fg = p.pine },
    DiagnosticVirtualTextHint = { fg = p.foam },
    GitSignsAdd = { fg = p.leaf },
    GitSignsChange = { fg = p.gold },
    GitSignsDelete = { fg = p.love },
  }

  for name, highlight in pairs(highlights) do
    if not highlight.link then
      local current = vim.api.nvim_get_hl(0, { name = name, link = false })
      highlight = vim.tbl_extend("force", current, highlight)
    end
    vim.api.nvim_set_hl(0, name, highlight)
  end

  vim.g.terminal_color_8 = p.muted
end

return M
