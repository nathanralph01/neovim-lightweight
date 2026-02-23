-- Initialize Mason
require("mason").setup()

-- Initialize Mason-LSPConfig
local mason_lspconfig = require("mason-lspconfig")

require('mason-lspconfig').setup({
  handlers = {
    function(server_name)
      require("lspconfig")[server_name].setup {}
    end
  },
})

-- Load LSPConfig
local lspconfig = require("lspconfig")

-- Lua language server setup
lspconfig.lua_ls.setup({
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
    },
  },
})

-- Other language server
lspconfig.html.setup({})
lspconfig.jdtls.setup({})
lspconfig.cssls.setup({})
lspconfig.sqls.setup({})
lspconfig.pyright.setup({})
lspconfig.eslint.setup({})
lspconfig.ts_ls.setup({
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  root_dir = lspconfig.util.root_pattern("package.json", "tsconfig.json", ".git"),
})
-- Diagnostics configuration
vim.diagnostic.config({
  virtual_text = {
    prefix = "!!", -- single icon only
    spacing = 0,
    format = function(diagnostic)
      return "" -- suppress the message
    end,
    severity = { min = vim.diagnostic.severity.ERROR },
  },
  signs = false,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

-- Keymaps for diagnostics and hover
vim.keymap.set('n', 'gl', function()
  vim.diagnostic.open_float(nil, { focusable = false, border = "rounded" })
end, { noremap = true, silent = true })

vim.keymap.set('n', 'gk', function()
  vim.lsp.buf.hover()
end, { noremap = true, silent = true })


-- Auto formatting --
