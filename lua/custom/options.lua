-- loaded after bd26.options
-- local o = vim.o
vim.diagnostic.config({ update_in_insert = true })
vim.o.updatetime = 200 -- ms; higher = calmer, lower = more live
-- o.relativenumber = true
vim.g.snipmate_snippets_path = "~/dev/snippets/dsa"
vim.api.nvim_create_autocmd({"BufWinLeave"}, {
  pattern = {"*.*"},
  desc = "save view (folds), when closing file",
  command = "mkview",
})
vim.api.nvim_create_autocmd({"BufWinEnter"}, {
  pattern = {"*.*"},
  desc = "load view (folds), when opening file",
  command = "silent! loadview"
})
