-- 引导并配置 lazy.nvim（插件管理器）
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- 按目录自动加载 lua/plugins/ 下的插件配置
    { import = "plugins" },
  },
  defaults = {
    lazy = true,
    version = false, -- 跟踪最新 commit
  },
  install = { colorscheme = { "habamax" } },
  checker = {
    enabled = false, -- 关闭插件更新检查
    notify = false,
  },
  rocks = {
    enabled = false,
  },
  git = {
    url_format = "git@github.com:%s.git",
    timeout = 600, -- 克隆超时 10 分钟
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
