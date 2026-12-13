-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

if vim.env.SSH_TTY or vim.env.SSH_CONNECTION then
  vim.opt.clipboard = "unnamedplus"

  local osc52 = require("vim.ui.clipboard.osc52")

  local function paste()
    return {
      vim.split(vim.fn.getreg(""), "\n", { plain = true }),
      vim.fn.getregtype(""),
    }
  end

  vim.g.clipboard = {
    name = "OSC 52",
    copy = {
      ["+"] = osc52.copy("+"),
      ["*"] = osc52.copy("*"),
    },
    paste = {
      ["+"] = paste,
      ["*"] = paste,
    },
  }
end

vim.opt.winborder = "rounded"
