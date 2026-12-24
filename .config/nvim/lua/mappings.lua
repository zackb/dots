vim.keymap.set("n", "<leader>r", function()
    vim.cmd "!cmake --build --preset debug && ./build/debug/meconium/meconium"
end, { desc = "Build and run C++ app" })

-- yank to system clipboard (deletes deliberately stay on internal registers)
vim.keymap.set("n", "y", '"+y')
vim.keymap.set("v", "y", '"+y')
vim.keymap.set("n", "Y", '"+y$')
vim.keymap.set("x", "Y", '"+Y')

-- paste from system clipboard unless a register is given
for _, key in ipairs { "p", "P" } do
    vim.keymap.set({ "n", "x" }, key, function()
        return vim.v.register == '"' and '"+' .. key or key
    end, { expr = true })
end

-- clear highlights on search when pressing <Esc> in normal mode
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- keep the builtin <C-l> reachable before overriding it below
vim.keymap.set("n", "<leader>l", vim.fn.maparg("<C-l>", "n"), { desc = "Redraw, clear search and multicursors" })

vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
