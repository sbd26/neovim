-- loaded after bd26.mappings
local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
