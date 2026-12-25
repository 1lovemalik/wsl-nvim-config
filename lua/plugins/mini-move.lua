-- No need to copy this inside `setup()`. Will be used automatically.
return {
  "nvim-mini/mini.move",
  opts = {
    mappings = {
      -- visual mode
      left = "<C-h>",
      right = "<C-l>",
      down = "<C-j>",
      up = "<C-k>",
      -- Normal mode (current line)
      line_left = "<C-H>",
      line_right = "<C-L>",
      line_down = "<C-J>",
      line_up = "<C-K>",
    },
  },
}
