-- LSP 配置：mason + 原生 vim.lsp.config（Neovim 0.11+）
-- 语言配置放在 lua/lsp/ 下，每个文件返回 server 的 opts 表
local servers = {
  ts_ls = require("lsp.ts"),
  cssls = require("lsp.css"),
  html = require("lsp.html"),
  jsonls = require("lsp.json"),
  tailwindcss = require("lsp.tailwindcss"),
  dartls = require("lsp.dart"),
}

return {
  {
    "mason-org/mason.nvim",
    cmd = { "Mason", "MasonInstall", "MasonUpdate" },
    build = ":MasonUpdate",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local mason_lspconfig = require("mason-lspconfig")
      -- dartls 随 Dart/Flutter SDK 自带（见 lua/lsp/dart.lua），不走 mason 安装
      mason_lspconfig.setup({
        ensure_installed = vim.tbl_filter(function(name)
          return name ~= "dartls"
        end, vim.tbl_keys(servers)),
      })

      -- blink.cmp 的 LSP 能力注入
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      -- 统一注册所有 server（vim.lsp.config 新 API）
      for name, opts in pairs(servers) do
        vim.lsp.config[name] = vim.tbl_deep_extend("force", {
          capabilities = capabilities,
        }, opts or {})
      end
      vim.lsp.enable(vim.tbl_keys(servers))
    end,
  },
  {
    -- LSP attach 时的快捷键
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
        callback = function(args)
          local map = function(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = "LSP: " .. desc })
          end
          map("gd", vim.lsp.buf.definition, "跳转定义")
          map("gr", vim.lsp.buf.references, "查找引用")
          map("gD", vim.lsp.buf.declaration, "跳转声明")
          map("gi", vim.lsp.buf.implementation, "跳转实现")
          map("K", vim.lsp.buf.hover, "悬停文档")
          map("<leader>rn", vim.lsp.buf.rename, "重命名")
          map("<leader>ca", vim.lsp.buf.code_action, "代码操作")
          map("<leader>fm", function()
            vim.lsp.buf.format({ async = true })
          end, "格式化")
        end,
      })
    end,
  },
}
