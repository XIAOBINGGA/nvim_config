-- 补全：blink.cmp
return {
  "saghen/blink.cmp",
  event = "InsertEnter",
  version = "*",
  dependencies = {
    "rafamadriz/friendly-snippets",
  },
  opts = {
    -- 补全来源：LSP 优先
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
    keymap = {
      preset = "default", -- Tab/Shift-Tab 切换、Enter 确认、C-n/C-p 上下
    },
    completion = {
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
      },
      menu = {
        draw = {
          columns = { { "kind_icon" }, { "label", gap = 1 }, { "source_name" } },
        },
      },
    },
    signature = {
      enabled = true, -- 函数签名提示
    },
  },
}
