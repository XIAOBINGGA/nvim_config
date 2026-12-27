-- Dart / Flutter (dartls)
-- 自动探测 flutter SDK 路径（fvm 优先，其次 brew，最后 PATH）
local function find_flutter_sdk()
  local fvm = vim.fn.expand("~/fvm/default")
  if vim.fn.isdirectory(fvm) == 1 then
    return fvm
  end
  local flutter_path = vim.fn.trim(vim.fn.system("command -v flutter"))
  if flutter_path ~= "" and vim.v.shell_error == 0 then
    return vim.fn.fnamemodify(flutter_path, ":h:h")
  end
  return nil
end

local opts = {
  flags = {
    debounce_text_changes = 150,
  },
  settings = {
    dart = {
      analysisExcludedFolders = {
        vim.fn.expand("$HOME/.pub-cache"),
      },
      updateImportsOnRename = true,
      completeFunctionCalls = true,
      showTodos = true,
    },
  },
}

local flutter_sdk = find_flutter_sdk()
if flutter_sdk then
  opts.cmd = { flutter_sdk .. "/bin/dart", "language-server", "--protocol=lsp" }
end

return opts
