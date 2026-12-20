local no_format_on_save = {
    "scala",
    "sbt",
    "python",
    "javascript",
    "typescript",
    "javascriptreact",
    "typescriptreact",
    "html",
}

require("conform").setup {
    formatters_by_ft = {
        lua = { "stylua" },
        cpp = { "clang_format" },
        c = { "clang_format" },
    },
    format_on_save = function(bufnr)
        if not vim.tbl_contains(no_format_on_save, vim.bo[bufnr].filetype) then
            return { timeout_ms = 500, lsp_format = "fallback" }
        end
    end,
}
