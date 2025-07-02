require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls" }
vim.lsp.enable(servers)

-- Configure TypeScript language server
vim.lsp.config('ts_ls', {
  cmd = { "npx", "typescript-language-server", "--stdio" },
  filetypes = { "javascript", "javascriptreact", "javascript.jsx", "typescript", "typescriptreact", "typescript.tsx" },
  root_dir = function(fname)
    return vim.fs.dirname(vim.fs.find({ "tsconfig.json", "package.json", "jsconfig.json", ".git" }, {
      upward = true,
      stop = vim.uv.os_homedir(),
      path = fname,
    })[1])
  end,
})
vim.lsp.enable({ "ts_ls" })

-- Configure Vue language server with TypeScript support
vim.lsp.config('vue_ls', {
  filetypes = { 'vue'},
  init_options = {
    vue = {
      hybridMode = false,
    },
  },
})
vim.lsp.enable({ "vue_ls" })

-- read :h vim.lsp.config for changing options of lsp servers
