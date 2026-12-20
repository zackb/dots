require("gitsigns").setup {
    signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "-" },
    },
    on_attach = function(bufnr)
        local gs = require "gitsigns"
        local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buf = bufnr, desc = desc })
        end

        map("]c", function()
            gs.nav_hunk "next"
        end, "Next hunk")
        map("[c", function()
            gs.nav_hunk "prev"
        end, "Prev hunk")

        map("<leader>hs", gs.stage_hunk, "Stage hunk")
        map("<leader>hr", gs.reset_hunk, "Reset hunk")
        map("<leader>hp", gs.preview_hunk, "Preview hunk")
        map("<leader>hb", function()
            gs.blame_line { full = true }
        end, "Blame line")
    end,
}

local function map(lhs, cmd)
    vim.keymap.set("n", lhs, ":" .. cmd .. "<CR>", { silent = true, desc = cmd })
end

map("<leader>gs", "Git")
map("<leader>gd", "Gdiffsplit")
map("<leader>gf", "Git add %")
map("<leader>gc", "Git commit")
map("<leader>gp", "Git push")
map("<leader>gl", "Git pull")
map("<leader>gb", "Git blame")
