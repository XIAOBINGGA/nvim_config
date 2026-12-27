-- 模糊搜索：telescope
return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "搜索文件" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "全局搜索内容" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "搜索 buffer" },
    { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "最近文件" },
    { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "文档符号" },
    { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "诊断列表" },
  },
  opts = {
    defaults = {
      path_display = { "truncate" },
      sorting_strategy = "ascending",
      layout_config = {
        horizontal = {
          prompt_position = "top",
        },
      },
      mappings = {
        i = {
          ["<C-j>"] = "move_selection_next",
          ["<C-k>"] = "move_selection_previous",
        },
      },
    },
    pickers = {
      find_files = {
        hidden = true,
      },
      live_grep = {
        additional_args = { "--hidden" },
      },
    },
  },
}
