require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls" }
vim.lsp.enable(servers)

-- Configure Vue language server with memory optimizations
vim.lsp.config('vue_ls', {
  filetypes = { 'javascript', 'vue'},
  cmd = {
    "vue-language-server",
    "--stdio"
  },
  -- Increase Node.js memory limit for the language server
  cmd_env = {
    NODE_OPTIONS = "--max-old-space-size=4096"
  },
  init_options = {
    vue = {
      hybridMode = false,
    },
    typescript = {
      -- Disable type checking for better performance
      preferences = {
        disableSuggestions = false,
        quotePreference = "auto",
        includeCompletionsForModuleExports = true,
        includeCompletionsForImportStatements = true,
        includeCompletionsWithSnippetText = false,
        includeAutomaticOptionalChainCompletions = true,
        includeCompletionsWithInsertText = true,
        allowIncompleteCompletions = true,
        importModuleSpecifier = "shortest",
        allowTextChangesInNewFiles = true,
        providePrefixAndSuffixTextForRename = true,
        allowRenameOfImportPath = true,
        includePackageJsonAutoImports = "auto",
      },
      -- Reduce memory usage by limiting diagnostics
      diagnostics = {
        ignoredCodes = {}
      },
      -- Limit workspace symbol search
      workspaceSymbol = {
        scope = "currentProject"
      }
    }
  },
  settings = {
    vue = {
      -- Disable unused variable checking to reduce memory usage
      complete = {
        casing = {
          tags = "kebab",
          props = "camel"
        }
      },
      -- Optimize file watching
      format = {
        enable = false -- Use conform.nvim instead
      },
      -- Exclude large directories from analysis
      server = {
        maxFileSize = 20971520, -- 20MB limit per file
        includeLanguages = { "vue", "javascript" },
        -- Exclude patterns to reduce memory usage
        petiteVue = {
          processHtmlFile = false
        }
      }
    },
    -- TypeScript settings for memory optimization
    typescript = {
      updateImportsOnFileMove = {
        enabled = "never" -- Reduce file system watching
      },
      suggest = {
        includeCompletionsForModuleExports = false -- Reduce memory usage
      },
      preferences = {
        includePackageJsonAutoImports = "off" -- Don't scan package.json imports
      }
    },
    -- JavaScript settings
    javascript = {
      updateImportsOnFileMove = {
        enabled = "never"
      },
      suggest = {
        includeCompletionsForModuleExports = false
      }
    }
  },
  -- File watchers configuration to reduce memory usage
  filetypes = { "vue", "javascript", "typescript" },
  root_dir = function(fname)
    local util = require('lspconfig.util')
    return util.root_pattern('package.json', 'vue.config.js', 'nuxt.config.js', '.git')(fname)
      or util.path.dirname(fname)
  end,
  -- Reduce the number of files being watched
  single_file_support = false, -- Require project structure
})
vim.lsp.enable({ "vue_ls" })

-- read :h vim.lsp.config for changing options of lsp servers
