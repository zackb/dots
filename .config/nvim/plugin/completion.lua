require("blink.cmp").setup {
    appearance = { nerd_font_variant = "normal" },
    completion = { documentation = { auto_show = true, auto_show_delay_ms = 500 } },
    sources = { default = { "lsp", "path", "snippets" } },
    fuzzy = { implementation = "lua" },
    signature = { enabled = true },
}
