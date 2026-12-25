-- Overseer -> Task Manager for files
-- Overseer: run current Python file with ./input.txt (same folder) as stdin
local PYTHON = "/home/linuxbrew/.linuxbrew/bin/python3"

return {
  "stevearc/overseer.nvim",
  cmd = { "OverseerToggle", "OverseerRun", "OverseerShell" },
  keys = {
    {
      "<leader>ri",
      function()
        local path = vim.fn.expand("%:p:h") .. "/input.txt"
        vim.cmd("split " .. vim.fn.fnameescape(path))
      end,
      desc = "Open input.txt next to current file",
    },
    {
      "<leader>rr",
      function()
        if vim.bo.filetype ~= "python" then
          vim.notify("Overseer: current buffer is not a Python file", vim.log.levels.WARN)
          return
        end
        vim.cmd("silent! wall")
        local file = vim.fn.expand("%:p")
        local dir = vim.fn.expand("%:p:h")
        local input = dir .. "/input.txt"
        if vim.fn.filereadable(input) == 0 then
          vim.fn.writefile({}, input) -- empty file => script gets EOF, not a hang
        end
        local overseer = require("overseer")
        local task = overseer.new_task({
          name = "py: " .. vim.fn.expand("%:t"),
          cmd = { "sh", "-c", '"$1" "$2" < "$3"', "_", PYTHON, file, input },
          cwd = dir,
          components = { "unique", "default" },
        })
        task:start()
        overseer.open({ enter = false, direction = "bottom" })
      end,
      desc = "Run current Python file with input.txt",
    },
    { "<leader>ot", "<cmd>OverseerToggle<cr>", desc = "Overseer: task list" },
  },
  opts = {},
}
