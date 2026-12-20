require("snacks").setup {
    image = { enabled = true, doc = { enabled = true, inline = true } },
    words = { enabled = true },
    explorer = { enabled = true },
    picker = {
        enabled = true,
        sources = {
            explorer = {
                hidden = true,
                ignored = true,
                win = { list = { keys = { ["<c-t>"] = "tab" } } },
            },
        },
    },
}

local function map(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, { desc = desc })
end

local picker = Snacks.picker
map("<leader>ff", function()
    picker.files()
end, "Find Files")
map("<leader>fg", function()
    picker.grep()
end, "Live Grep")
map("<leader>fb", function()
    picker.buffers()
end, "Buffers")
map("<leader>fh", function()
    picker.help()
end, "Help Tags")
map("<leader>fs", function()
    picker.lsp_symbols()
end, "Symbols")
map("<leader>fr", function()
    picker.recent()
end, "Browse old files")
map("<leader>q", function()
    picker.diagnostics_buffer()
end, "Show diagnostics for buffer")

map("\\", function()
    local explorer = picker.get({ source = "explorer" })[1]
    if explorer then
        explorer:close()
    else
        Snacks.explorer.reveal()
    end
end, "Toggle explorer at current file")
map("<leader>e", function()
    Snacks.explorer.reveal()
end, "Reveal current file")

map("grr", function()
    picker.lsp_references()
end, "LSP: References")
map("gri", function()
    picker.lsp_implementations()
end, "LSP: Implementations")
map("grd", function()
    picker.lsp_definitions()
end, "LSP: Definitions")
map("grt", function()
    picker.lsp_type_definitions()
end, "LSP: Type Definitions")
map("gO", function()
    picker.lsp_symbols()
end, "LSP: Document Symbols")
map("gW", function()
    picker.lsp_workspace_symbols()
end, "LSP: Workspace Symbols")
