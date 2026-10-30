-- ~/.config/nvim/lua/plugins/asm.lua
return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      asm_lsp = {},
    },
  },
}
