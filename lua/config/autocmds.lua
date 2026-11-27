-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- Disable autoformat for lua files
-- vim.api.nvim_create_autocmd({ "FileType" }, {
--   pattern = {
--     "javascript",
--     "javascriptreact",
--     "javascript.jsx",
--     "typescript",
--     "typescriptreact",
--     "typescript.tsx",
--   },
--
--   callback = function()
--     vim.b.autoformat = false
--   end,
-- })

-- 自动保存防抖:TextChanged 高频触发,立即写盘会连带 LSP didSave/gitsigns 刷新,
-- 用 1 秒空闲定时器合并连续改动;InsertLeave 仍立即保存
local AUTOSAVE_DEBOUNCE_MS = 1000

---@nodoc
local function save()
  local buf = vim.api.nvim_get_current_buf()

  vim.api.nvim_buf_call(buf, function()
    vim.cmd("silent! write")
  end)
end

---@type uv_timer_t|nil
local autosave_timer

---@nodoc
local function save_debounced()
  if autosave_timer then
    autosave_timer:stop()
  else
    autosave_timer = assert((vim.uv or vim.loop).new_timer())
  end

  autosave_timer:start(AUTOSAVE_DEBOUNCE_MS, 0, vim.schedule_wrap(function()
    if not autosave_timer then
      return
    end
    autosave_timer:stop()
    autosave_timer:close()
    autosave_timer = nil
    save()
  end))
end

vim.api.nvim_create_augroup("AutoSave", {
  clear = true,
})

vim.api.nvim_create_autocmd("InsertLeave", {
  callback = function()
    save()
  end,
  pattern = "*",
  group = "AutoSave",
})

vim.api.nvim_create_autocmd("TextChanged", {
  callback = function()
    save_debounced()
  end,
  pattern = "*",
  group = "AutoSave",
})

-- 外部修改文件后自动 reload
vim.api.nvim_create_augroup("AutoRead", { clear = true })

-- 注意: 不要把 CursorHold/CursorHoldI 加进来 —— updatetime 只有 300ms,
-- 插入模式每次停顿都会跑 checktime(stat 全部 buffer),是打字顿挫的常见来源。
-- BufEnter + FocusGained 已足够覆盖绝大多数外部修改场景。
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
  group = "AutoRead",
  pattern = "*",
  command = "checktime", -- 检查并读入外部改动(配合 autoread 生效)
})

vim.api.nvim_create_autocmd("FileChangedShellPost", {
  group = "AutoRead",
  pattern = "*",
  callback = function(args)
    vim.notify("已重新加载被外部修改的文件: " .. vim.fn.fnamemodify(args.file, ":t"), vim.log.levels.INFO)
  end,
})

-- Python/Go 等语言使用 4 空格缩进
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "python", "go" },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
  end,
})
