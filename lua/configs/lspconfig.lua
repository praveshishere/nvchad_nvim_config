require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls" }
vim.lsp.enable(servers)

-- Configure Vue language server with TypeScript support
vim.lsp.config('vue_ls', {
  filetypes = { 'javascript', 'vue'},
  init_options = {
    vue = {
      hybridMode = false,
    },
  },
})
vim.lsp.enable({ "vue_ls" })

-- read :h vim.lsp.config for changing options of lsp servers
