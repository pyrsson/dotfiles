-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.maplocalleader = ","
vim.opt.shiftwidth = 0
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.signcolumn = "yes"
vim.opt.autoread = true
vim.opt.cursorline = true
vim.opt.linebreak = true
vim.opt.wrap = true
vim.opt.mousescroll = "ver:1,hor:1"

vim.opt.scrolloff = 8

vim.opt.termguicolors = true

vim.opt.timeoutlen = 700
vim.g.root_spec = { "cwd" }
vim.g.lazyvim_picker = "snacks"
vim.g.ai_cmp = false
vim.g.snacks_animate = false

-- Detect filetypes in the dotfiles repo as if files lived in their stowed location
-- (dot-config/ -> ~/.config/), and give *.tera templates a compound `tera.<inner>` filetype.
local function stowed_path(path)
  local config = vim.env.XDG_CONFIG_HOME or (vim.env.HOME .. "/.config")
  return (path:gsub("^.*/dot%-config/", config .. "/"))
end

vim.filetype.add({
  extension = {
    dtsi = "dts",
  },
  pattern = {
    [".*/dot%-config/.*"] = {
      function(path, bufnr)
        return vim.filetype.match({ filename = stowed_path(path), buf = bufnr })
      end,
      { priority = 10 },
    },
    [".*%.tera"] = {
      function(path, bufnr)
        local inner = vim.filetype.match({ filename = stowed_path(path:sub(1, -6)), buf = bufnr })
        return inner and ("tera." .. inner) or "tera"
      end,
      { priority = 20 },
    },
  },
})

vim.g.diffs = {
  integrations = {
    neogit = true,
  },
}
