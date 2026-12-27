-- 语法高亮：treesitter（新版 main 分支 API）
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local parsers = {
      "lua",
      "vim",
      "vimdoc",
      "typescript",
      "tsx",
      "javascript",
      "css",
      "scss",
      "html",
      "json",
      "dart",
      "markdown",
      "markdown_inline",
      "yaml",
    }
    require("nvim-treesitter").install(parsers)

    -- 已安装 parser 的文件类型启用高亮
    local installed = require("nvim-treesitter")
    vim.api.nvim_create_autocmd("FileType", {
      pattern = {
        "lua", "vim", "vimdoc",
        "typescript", "typescriptreact", "javascript", "javascriptreact",
        "css", "scss", "html", "json", "dart",
        "markdown", "yaml",
      },
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if lang and installed.is_installed(lang) then
          vim.treesitter.start(args.buf, lang)
        end
      end,
    })
  end,
}
