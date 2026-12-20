-- Neovim bundles c, lua, markdown, query, vim and vimdoc.
require("nvim-treesitter").install {
    "bash",
    "cmake",
    "cpp",
    "css",
    "diff",
    "go",
    "html",
    "javascript",
    "json",
    "python",
    "rust",
    "toml",
    "typescript",
    "yaml",
}

-- Fails harmlessly for filetypes without a parser.
vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})
