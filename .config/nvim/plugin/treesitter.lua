-- Neovim bundles c, lua, markdown, query, vim and vimdoc.
local parsers = {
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

local function install_parsers()
    require("nvim-treesitter").install(parsers)
end

if vim.fn.executable "tree-sitter" == 1 then
    install_parsers()
else
    -- first start on new machine
    require("mason-registry"):on(
        "package:install:success",
        vim.schedule_wrap(function(pkg)
            if pkg.name == "tree-sitter-cli" then
                install_parsers()
            end
        end)
    )
end

-- Fails harmlessly for filetypes without a parser.
vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})
