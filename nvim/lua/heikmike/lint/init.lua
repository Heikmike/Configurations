local lint = require('lint')

lint.linters_by_ft = {
  go = { 'go_linter', },
  python = { 'ruff', },
}

-- Automatically run linters on save
vim.api.nvim_create_autocmd({ "BufWritePost" }, {
  callback = function()
    lint.try_lint()
  end,
})
