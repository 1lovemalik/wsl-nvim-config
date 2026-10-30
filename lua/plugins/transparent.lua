-- Transparency Helper for nvim config
-- Transparency plugin setup
-- USAGE -> :TransparentEnable, :TransparentToggle

return {
  "xiyaowong/transparent.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    extra_groups = {
      "NormalFloat",
      "FloatTitle",
      "Pmenu",
      "PmenuSbar",
      "PmenuThumb",
    },
    exclude_groups = {
      "FloatBorder",
    },
    -- Runs after every clear (startup, toggle, colorscheme change).
    -- clear_prefix wipes bg from every group starting with the prefix,
    -- so you don't have to name each plugin's individual groups.
    on_clear = function()
      local clear = require("transparent").clear_prefix
      clear("Lazy")
      clear("Mason")
      clear("Snacks")
      clear("WhichKey")
      clear("Notify") -- notifications
      clear("Noice") -- only if you use noice; harmless if not
    end,
  },
}
