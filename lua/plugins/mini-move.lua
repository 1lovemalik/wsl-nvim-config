-- No need to copy this inside `setup()`. Will be used automatically.
return {
  "nvim-mini/mini.move",
  opts = {
    mappings = {
      -- visual mode
      left = "<m-h>",
      right = "<m-l>",
      down = "<m-j>",
      up = "<m-k>",
      -- Normal mode (current line)
      line_left = "<M-H>",
      line_right = "<M-L>",
      line_down = "<M-J>",
      line_up = "<M-K>",
    },
  },
}
