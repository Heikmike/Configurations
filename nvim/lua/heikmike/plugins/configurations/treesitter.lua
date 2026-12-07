local treesitter = require("nvim-treesitter")

treesitter.setup({})

local lua_highlights = vim.api.nvim_get_runtime_file("queries/lua/highlights.scm", false)[1]
if lua_highlights then
  local query = table.concat(vim.fn.readfile(lua_highlights), "\n")
  query = query:gsub("%(binary_expression\n%s+operator: _ @operator%)\n\n", "")
  query = query:gsub("%(unary_expression\n%s+operator: _ @operator%)\n\n", "")
  vim.treesitter.query.set("lua", "highlights", query)
end

local treesitter_group = vim.api.nvim_create_augroup("heikmike_treesitter", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  group = treesitter_group,
  callback = function(args)
    local language = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
    if language and vim.list_contains(treesitter.get_installed(), language) then
      vim.treesitter.start(args.buf, language)
      vim.wo.foldmethod = "expr"
      vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    end
  end,
})
