-- ~/.config/nvim/lua/plugins/clangd.lua
return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      clangd = {
        cmd = { "clangd", "--query-driver=/usr/bin/gcc*,/usr/bin/cc" },
      },
    },
  },
}
