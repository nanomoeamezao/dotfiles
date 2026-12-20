require "nvchad.options"

local opt = vim.o
local g = vim.g

opt.timeoutlen = 400
opt.clipboard = ""
opt.title = true
opt.relativenumber = true
opt.cmdheight = 0
-- opt.statusline = ""

g.vscode_snippets_path = vim.fn.stdpath "config" .. "/lua/custom/snippets/json"

g.markdown_folding = 1
g.neovide_cursor_animation_length = 0
g.neovide_cursor_trail_length = 0
g.neovide_refresh_rate = 60
opt.guifont = "JetBrainsMono Nerd Font:h14"
opt.spelllang = "en,ru"
opt.swapfile = false
opt.completeopt = { "menu", "menuone" }
opt.smoothscroll = true

vim.cmd "set diffopt+=linematch:50"
require("vim._core.ui2").enable {}
opt.langmap =
  "ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz"
require "branch_review"

vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("ClipboardYank", { clear = true }),
  callback = function()
    local event = vim.v.event
    if event.operator == "y" then
      vim.hl.hl_op { timeout = 2000 }
      if event.regname ~= "+" then
        vim.fn.setreg("+", event.regcontents, event.regtype)
      end
    end
  end,
})
