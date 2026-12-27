-- 主题：catppuccin
return {
  "catppuccin/nvim",
  name = "catppuccin",
  lazy = false,
  priority = 1000,
  opts = {
    background = {
      light = "latte",
      dark = "mocha",
    },
  },
  config = function(plugin, opts)
    require("catppuccin").setup(opts)
    vim.o.background = "light"
    vim.cmd.colorscheme("catppuccin")
  end,
}
