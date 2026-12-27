-- 文件树：nvim-tree
return {
  "nvim-tree/nvim-tree.lua",
  cmd = { "NvimTreeToggle", "NvimTreeFocus", "NvimTreeOpen" },
  keys = {
    { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "文件树开关" },
    { "<leader>o", "<cmd>NvimTreeFocus<cr>", desc = "聚焦文件树" },
  },
  opts = {
    view = {
      width = 30,
      side = "left",
    },
    filters = {
      dotfiles = false,
      git_ignored = false,
    },
    git = {
      enable = true,
    },
    renderer = {
      group_empty = true,
      icons = {
        show = {
          git = true,
          folder = true,
          file = true,
        },
      },
    },
    actions = {
      open_file = {
        quit_on_open = false,
      },
    },
  },
}
