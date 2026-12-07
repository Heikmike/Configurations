local dap = require("dap")

local lldb_path = "/Library/Developer/CommandLineTools/usr/bin/lldb-dap"

dap.adapters.rust = {
  type = "executable",
  command = lldb_path,
}

dap.configurations.rust = {
  {
    type = "rust",
    request = "launch",
    name = "Debug project",
    program = "${workspaceFolder}/target/debug/${workspaceFolderBasename}",
    cwd = "${workspaceFolder}",
  },
}
