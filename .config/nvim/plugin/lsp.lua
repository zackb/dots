require("mason").setup()
require("mason-tool-installer").setup {
    -- Mason package names
    ensure_installed = {
        "bash-language-server",
        "clangd",
        "css-lsp",
        "gopls",
        "html-lsp",
        "json-lsp",
        "lua-language-server",
        "marksman",
        "pyright",
        "terraform-ls",
        "typescript-language-server",
        "vim-language-server",
        "yaml-language-server",

        "stylua",

        "codelldb",
        "delve",
    },
}

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim", "Snacks" } },
            workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
        },
    },
})

-- nvim-lspconfig server names
vim.lsp.enable {
    "bashls",
    "clangd",
    "cssls",
    "gopls",
    "html",
    "jsonls",
    "lua_ls",
    "marksman",
    "pyright",
    "terraformls",
    "ts_ls",
    "vimls",
    "yamlls",
}

vim.diagnostic.config { virtual_text = true, severity_sort = true }

-- Pickers for grr, grd, gO etc. are in snacks.lua; K, grn and gra are builtin.
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "LSP: Rename" })
vim.keymap.set("n", "grD", vim.lsp.buf.declaration, { desc = "LSP: Declaration" })
vim.keymap.set("n", "<leader>th", function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "LSP: Toggle Inlay Hints" })

vim.api.nvim_create_autocmd("LspProgress", {
    callback = function(ev)
        local value = ev.data.params.value
        vim.api.nvim_echo({ { value.message or "done" } }, false, {
            id = "lsp." .. ev.data.params.token,
            kind = "progress",
            source = "vim.lsp",
            title = value.title,
            status = value.kind ~= "end" and "running" or "success",
            percent = value.percentage,
        })
    end,
})
