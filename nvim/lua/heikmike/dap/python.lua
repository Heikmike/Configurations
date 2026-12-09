local dap = require('dap')

local pythonVenv = function()
  local venv = os.getenv('VIRTUAL_ENV')
  if venv then
    return venv .. '/bin/python3'
  else
    return '/usr/bin/python3'
  end
end

dap.adapters.python = {
  type = "executable",
  command = pythonVenv(),
  args = { "-m", "debugpy.adapter" },
}

dap.configurations.python = {
  {
    type = "python",
    request = "launch",
    name = "Launch file",
    program = "${file}",
    pythonPath = pythonVenv(),
  },
  {
    type = "python",
    request = "launch",
    name = "Launch Main",
    program = "${workspaceFolder}/src/main.py",
    pythonPath = pythonVenv(),
    cwd = "${workspaceFolder}",
  },
}
