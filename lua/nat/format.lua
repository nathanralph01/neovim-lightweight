vim.opt.tabstop = 2      -- number of visual spaces per tab
vim.opt.shiftwidth = 2   -- spaces for indentation
vim.opt.expandtab = true -- convert tabs to spaces

vim.opt.number = true

local function format_with_prettier()
  local filepath = vim.api.nvim_buf_get_name(0)
  local cmd = {
    "prettier",
    "--write",
    "--tab-width",
    "2",
    filepath,
  }
  vim.fn.jobstart(cmd, {
    stdout_buffered = true,
    on_exit = function()
      vim.cmd("edit!") -- reload file after formatting
    end,
  })
end

vim.keymap.set("n", "<leader>fc", function()
  local ft = vim.bo.filetype
  if vim.tbl_contains({ "javascript", "javascriptreact", "typescript", "typescriptreact" }, ft) then
    format_with_prettier()
  else
    vim.lsp.buf.format({ async = true })
  end
end, { desc = "Format file with Prettier or LSP" })
