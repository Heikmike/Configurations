local lint = require('lint')

lint.linters.go_linter = {
  cmd = 'golangci-lint',
  args = { 'run' },
  stream = 'stdout',
  -- Parses the output of golangci-lint for
  -- Neovim to understand
  parser = function(output, _, _)
    local items = {}
    for line in vim.gsplit(output, '\n') do
      local parts = vim.split(line, ':')

      if #parts < 4 then
        goto continue
      end

      local fullMessage = table.concat(parts, " ", 4)
      local myCol
      local myLine
      if tonumber(parts[3]) ~= nil then
        myCol = tonumber(parts[3])
      else
        myCol = 0
      end

      if tonumber(parts[2]) ~= nil then
        myLine = tonumber(parts[2] - 1)
      else
        myLine = 0
      end

      table.insert(items, {
        filename = parts[1],
        lnum = myLine,
        col = myCol,
        message = fullMessage,
        severity = vim.lsp.protocol.DiagnosticSeverity.Error,
      })
      ::continue::
    end
    return items
  end,
}
