-- 自动命令
local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- 打开文件时恢复上次光标位置
local restore = augroup("restore-cursor", { clear = true })
autocmd("BufReadPost", {
  group = restore,
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, { mark[1], mark[2] })
    end
  end,
})

-- 保存时去除行尾空格
local trim = augroup("trim-trailing", { clear = true })
autocmd("BufWritePre", {
  group = trim,
  callback = function()
    local save = vim.fn.winsaveview()
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(save)
  end,
})

-- 高亮复制文本时的 yank 区域
local yank = augroup("highlight-yank", { clear = true })
autocmd("TextYankPost", {
  group = yank,
  callback = function()
    vim.hl.on_yank({ timeout = 200 })
  end,
})

-- 关闭自动换行的文件类型里启用 wrap 快捷键
local wrap = augroup("wrap-toggle", { clear = true })
autocmd("FileType", {
  group = wrap,
  pattern = { "markdown", "gitcommit" },
  callback = function()
    vim.opt_local.wrap = true
  end,
})
