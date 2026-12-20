require("render-markdown").setup { file_types = { "markdown" } }

-- Default notebook, so :ZkNew and :ZkNotes work from anywhere.
vim.env.ZK_NOTEBOOK_DIR = vim.fn.expand "~/Documents/notes"

require("zk").setup {
    picker = "snacks_picker",
    lsp = {
        config = { capabilities = require("blink.cmp").get_lsp_capabilities() },
        auto_attach = { enabled = true, filetypes = { "markdown" } },
    },
}

local function map(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { silent = true, desc = "Zk: " .. desc })
end

map("n", "<leader>zn", "<Cmd>ZkNew { title = vim.fn.input('Title: ') }<CR>", "new note")
map("n", "<leader>zo", "<Cmd>ZkNotes { sort = { 'modified' } }<CR>", "open notes")
map(
    "n",
    "<leader>zf",
    "<Cmd>ZkNotes { sort = { 'modified' }, match = { vim.fn.input('Search: ') } }<CR>",
    "search notes"
)
map("n", "<leader>zt", "<Cmd>ZkTags<CR>", "tags")
map("n", "<leader>zb", "<Cmd>ZkBacklinks<CR>", "backlinks")
map("n", "<leader>zl", "<Cmd>ZkLinks<CR>", "outbound links")
map("v", "<leader>zf", ":'<,'>ZkMatch<CR>", "match selection")
map("v", "<leader>zn", ":'<,'>ZkNewFromTitleSelection<CR>", "new note from selection")
