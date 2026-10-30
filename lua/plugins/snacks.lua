-- snacks values
return {
  "folke/snacks.nvim",
  opts = {
    styles = {
      float = { backdrop = false }, -- no dimming layer behind floats
    },
    -- snacks picker/explorer windows
    picker = {
      win = {
        input = { wo = { winblend = 0 } },
        list = { wo = { winblend = 0 } },
      },
    },
  },
}
