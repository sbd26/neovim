-- ~/.config/nvim/init.lua  (bd26 starter)  -> replace YOUR_GITHUB_USER
vim.g.base2_cache = vim.fn.stdpath "data" .. "/base2_cache/"
vim.g.mapleader = " "

-- bootstrap lazy.nvim
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end
vim.opt.rtp:prepend(lazypath)

local lazy_config = {
  defaults = { lazy = true },
  install = { colorscheme = { "bd26" } },
  performance = {
    rtp = {
      disabled_plugins = {
        "2html_plugin", "tohtml", "getscript", "getscriptPlugin", "gzip", "logipat", "netrw", "netrwPlugin",
        "netrwSettings", "netrwFileHandlers", "matchit", "tar", "tarPlugin", "rrhelper", "spellfile_plugin",
        "vimball", "vimballPlugin", "zip", "zipPlugin", "tutor", "rplugin", "syntax", "synmenu", "optwin",
        "compiler", "bugreport", "ftplugin",
      },
    },
  },
}

local spec = {
  {
    "sbd26/bd26",
    lazy = false,
    import = "bd26.plugin",
    config = function() require "bd26" end,
    build = function() require("base2").load_all_highlights() end,
  },
}
if vim.uv.fs_stat(vim.fn.stdpath "config" .. "/lua/custom/plugins.lua") then
  table.insert(spec, { import = "custom.plugins" })
end

require("lazy").setup(spec, lazy_config)

-- theme highlights (compiled cache)
if not vim.uv.fs_stat(vim.g.base2_cache .. "defaults") then require("base2").load_all_highlights() end
dofile(vim.g.base2_cache .. "defaults")
dofile(vim.g.base2_cache .. "statusline")

-- core modules, then your custom/* on top
local function try(mod)
  local ok, err = pcall(require, mod)
  if not ok and not tostring(err):find("module '" .. mod .. "' not found", 1, true) then
    vim.notify(tostring(err), vim.log.levels.ERROR)
  end
end

require "bd26.options"
try "custom.options"
require "bd26.autocmds"
vim.schedule(function()
  require "bd26.mappings"
  try "custom.mappings"
end)
