-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- sanatize keyboard before paste
vim.g.clipboard = {
  name = "myClipboard",
  copy = {
    ["+"] = "wl-copy", -- Change to 'xclip -sel clip' or your provider if not on Wayland
    ["*"] = "wl-copy",
  },
  paste = {
    ["+"] = function()
      return vim.fn.systemlist('wl-paste --no-newline | tr -d "\r"')
    end,
    ["*"] = function()
      return vim.fn.systemlist('wl-paste --primary --no-newline | tr -d "\r"')
    end,
  },
  cache_enabled = 1,
}

vim.opt.winblend = 0 -- normal windows stay solid
vim.opt.pumblend = 0 -- popup menu

-- ============ Alduin colorscheme ============
vim.g.alduin_Shout_Animal_Allegiance = 1
vim.g.alduin_Shout_Aura_Whisper = 1
vim.opt.termguicolors = true

-- Background variant (uncomment at most one)
-- vim.g.alduin_Shout_Dragon_Aspect = 1 -- almost-black
-- vim.g.alduin_Shout_Become_Ethereal = 1 -- pure black

-- Patch diagnostic + float groups (register before colorscheme)
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "alduin",
  callback = function()
    local hl = vim.api.nvim_set_hl
    hl(0, "DiagnosticError", { fg = "#FF2D2D", bold = true })
    hl(0, "DiagnosticWarn", { fg = "#FFD60A", bold = true })
    hl(0, "DiagnosticInfo", { link = "Cyan" })
    hl(0, "DiagnosticHint", { link = "Grey" })
    hl(0, "NormalFloat", { fg = "#dfdfaf", bg = "NONE" })

    -- Fill transparent groups
    hl(0, "FloatBorder", { fg = "#dfaf87", bg = "NONE" }) -- Cyan border, transparent fill
    hl(0, "FloatTitle", { fg = "#dfaf87", bg = "NONE" }) -- Soft_Orange title

    -- Snacks Transparency
    -- snacks windows → inherit transparent float styling
    hl(0, "SnacksNormal", { link = "NormalFloat" })
    hl(0, "SnacksBackdrop", { bg = "NONE" })
    hl(0, "SnacksPicker", { link = "NormalFloat" })
    hl(0, "SnacksPickerList", { link = "NormalFloat" })
    hl(0, "SnacksPickerInput", { link = "NormalFloat" })
    hl(0, "SnacksExplorerNormal", { link = "NormalFloat" })

    -- Noice Popups and CmdLine Popups
    hl(0, "NoiceCmdlinePopupBorder", { fg = "#dfaf87", bg = "NONE" })
    hl(0, "NoiceCmdlinePopupTitle", { fg = "#dfaf87", bg = "NONE" })

    -- function/lsp reference matching highlighting
    hl(0, "LspReferenceText", { bg = "NONE", underline = true })
    hl(0, "LspReferenceRead", { bg = "NONE", underline = true })
    hl(0, "LspReferenceWrite", { bg = "NONE", underline = true })
  end,
})

-- Terminal buffer palette (only if you use :terminal)
local ansi = {
  "#1c1c1c",
  "#af5f5f",
  "#87875f",
  "#dfaf87",
  "#878787",
  "#875f5f",
  "#87afaf",
  "#dfdfaf",
  "#878787",
  "#af5f5f",
  "#87875f",
  "#dfaf87",
  "#878787",
  "#875f5f",
  "#87afaf",
  "#dfdfaf",
}
for i, c in ipairs(ansi) do
  vim.g["terminal_color_" .. (i - 1)] = c
end

-- ensure all is loaded
if vim.g.colors_name == "alduin" then
  vim.cmd("doautocmd ColorScheme alduin")
end
-- ============================================
