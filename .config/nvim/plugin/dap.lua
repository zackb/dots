local dap = require "dap"
local dapui = require "dapui"

dapui.setup {
    icons = { expanded = "▾", collapsed = "▸", current_frame = "*" },
    controls = {
        icons = {
            pause = "⏸",
            play = "▶",
            step_into = "⏎",
            step_over = "⏭",
            step_out = "⏮",
            step_back = "b",
            run_last = "▶▶",
            terminate = "⏹",
            disconnect = "⏏",
        },
    },
}

dap.listeners.after.event_initialized["dapui_config"] = dapui.open
dap.listeners.before.event_terminated["dapui_config"] = dapui.close
dap.listeners.before.event_exited["dapui_config"] = dapui.close

require("dap-go").setup {}

dap.adapters.codelldb = { type = "executable", command = "codelldb" }
dap.configurations.cpp = {
    {
        name = "Launch",
        type = "codelldb",
        request = "launch",
        program = function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
        end,
        cwd = "${workspaceFolder}",
    },
}
dap.configurations.c = dap.configurations.cpp

local function map(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, { desc = "Debug: " .. desc })
end

map("<leader>dc", dap.continue, "Start/Continue")
map("<leader>di", dap.step_into, "Step Into")
map("<leader>dn", dap.step_over, "Step Over")
map("<leader>do", dap.step_out, "Step Out")
map("<leader>db", dap.toggle_breakpoint, "Toggle Breakpoint")
map("<leader>B", function()
    dap.set_breakpoint(vim.fn.input "Breakpoint condition: ")
end, "Set Breakpoint")
map("<leader>du", dapui.toggle, "Toggle UI / last session result")
