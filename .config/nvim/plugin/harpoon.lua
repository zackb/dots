local harpoon = require "harpoon"
harpoon:setup()
local list = harpoon:list()

vim.keymap.set("n", "<leader>ma", function()
    list:add()
end, { desc = "Harpoon add file" })
vim.keymap.set("n", "<leader>md", function()
    list:remove()
end, { desc = "Harpoon remove file" })
vim.keymap.set("n", "<leader>mm", function()
    harpoon.ui:toggle_quick_menu(list)
end, { desc = "Harpoon quick menu" })

for i = 1, 4 do
    vim.keymap.set("n", "<leader>" .. i, function()
        list:select(i)
    end, { desc = "Harpoon file " .. i })
end
