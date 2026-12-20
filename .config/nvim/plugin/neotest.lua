local nt = require "neotest"
nt.setup {
    adapters = {
        -- -race needs cgo, so it is left out
        require "neotest-golang" { go_test_args = { "-v", "-count=1" } },
    },
}

vim.keymap.set("n", "<leader>tt", nt.run.run, { desc = "Test nearest" })
vim.keymap.set("n", "<leader>tf", function()
    nt.run.run(vim.fn.expand "%")
end, { desc = "Test file" })
vim.keymap.set("n", "<leader>ta", function()
    nt.run.run(vim.fn.getcwd())
end, { desc = "Test all" })
vim.keymap.set("n", "<leader>ts", nt.summary.toggle, { desc = "Test summary" })
vim.keymap.set("n", "<leader>to", nt.output.open, { desc = "Test output" })
