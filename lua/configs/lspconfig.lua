require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls" }
vim.lsp.enable(servers)

-- Configure Vue language server with memory optimization
vim.lsp.config('vue_ls', {
  filetypes = { 'javascript', 'vue'},
  -- Increase Node.js memory limit for the language server
  init_options = {
    vue = {
      hybridMode = false,
    },
  },
  settings = {
    -- Exclude node_modules from file watching and analysis
    vue = {
      server = {
        -- Exclude node_modules to reduce memory usage
        exclude = {
          "**/dist/**",
          "**/build/**"
        }
      }
    }
  }
})
vim.lsp.enable({ "vue_ls" })

-- read :h vim.lsp.config for changing options of lsp servers
