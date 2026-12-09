require("heikmike.dap.rust")
require("heikmike.dap.scala")
require("heikmike.dap.python")
require("heikmike.dap.javascript")

--
-- INFO: Adapter = Debug server. Type "server" means we manually launch the server and we explain in the adapter how to connect to it. Type "executable"
-- means we explain in the adapter how Neovim should start the debug server
-- INFO: Configurations = Debugees, i.e. applications that are being debugged. "type" is the name of the adapter. Request "attach" means we manually
-- started the debugee and we specify how to reach out to it.
local bind = vim.keymap.set
local dap = require("dap")
local widgets = require('dap.ui.widgets')

vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "", linehl = "", numhl = "" })
vim.fn.sign_define("DapStopped", { text = "󰐊", texthl = "", linehl = "", numhl = "" })

-- Key bindings
bind('n', '<leader>dc', function() dap.continue() end)
bind('n', '<leader>db', function() dap.toggle_breakpoint() end)
bind('n', '<leader>K', function() widgets.hover() end)
bind('n', '<leader>sc', function() widgets.cursor_float(widgets.scopes) end)
bind('n', '<leader>dn', function() dap.step_over() end)
bind('n', '<leader>ds', function() dap.step_into() end)
bind('n', '<leader>dr', function()
  dap.repl.toggle({ width = 20 }, 'vertical split')
  vim.cmd("wincmd h")
  vim.cmd("wincmd L")
  vim.cmd("wincmd h")
  -- vim.cmd("65 wincmd <")
end)
bind('n', '<leader>dt', function()
  local session = assert(dap.session(), "has active session")
  if session.config and session.config.request == "attach" then
    dap.disconnect({ terminateDebugee = false })
  else
    dap.terminate()
  end
end)
bind('n', '<leader>dx', function()
  dap.terminate({
    disconnectArgs = { restart = true }
  })
end)
bind('n', '<leader>dl', function() dap.run_last() end)
bind('n', '<leader>cb', function() dap.clear_breakpoints() end)
