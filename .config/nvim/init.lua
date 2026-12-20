require "vim-options"
require "mappings"
require "comments"

vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
            if not ev.data.active then
                vim.cmd.packadd "nvim-treesitter"
            end
            vim.cmd "TSUpdate"
        end
    end,
})

local function gh(repo, opts)
    return vim.tbl_extend("force", { src = "https://github.com/" .. repo }, opts or {})
end

-- plugins configured in plugin/*.lua
vim.pack.add({
    -- themes
    gh("rose-pine/neovim", { name = "rose-pine" }),
    gh("projekt0n/github-nvim-theme", { name = "github-theme" }),
    gh("catppuccin/nvim", { name = "catppuccin" }),

    -- ui and navigation
    gh "folke/snacks.nvim",
    gh "folke/which-key.nvim",
    gh "nvim-lua/plenary.nvim", -- required by harpoon and neotest
    gh("ThePrimeagen/harpoon", { version = "harpoon2" }),

    -- editing
    gh("nvim-treesitter/nvim-treesitter", { version = "main" }),
    gh("saghen/blink.cmp", { version = vim.version.range "1" }),
    gh "rafamadriz/friendly-snippets",
    gh "stevearc/conform.nvim",

    -- lsp
    gh "neovim/nvim-lspconfig",
    gh "mason-org/mason.nvim",
    gh "WhoIsSethDaniel/mason-tool-installer.nvim",

    -- git
    gh "lewis6991/gitsigns.nvim",
    gh "tpope/vim-fugitive",

    -- debugging and tests
    gh "nvim-neotest/nvim-nio", -- required by dap-ui and neotest
    gh "mfussenegger/nvim-dap",
    gh "rcarriga/nvim-dap-ui",
    gh "leoluz/nvim-dap-go",
    gh "nvim-neotest/neotest",
    gh "fredrikaverpil/neotest-golang",

    -- notes
    gh "MeanderingProgrammer/render-markdown.nvim",
    gh "zk-org/zk-nvim",
}, { confirm = false })
