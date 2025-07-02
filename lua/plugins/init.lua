return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  {
  	"nvim-treesitter/nvim-treesitter",
  	opts = {
  		ensure_installed = {
  			"vim", "lua", "vimdoc",
        "html", "css", "vue", "javascript", "typescript"
  		},
  	},
  },

  {
    "nvim-telescope/telescope.nvim",
    opts = {
      defaults = {
        vimgrep_arguments = {
          "rg",
          "--color=never",
          "--no-heading",
          "--with-filename",
          "--line-number",
          "--column",
          "--smart-case",
          "--hidden",
          "--glob=!.git/",
        },
        file_ignore_patterns = {
          "node_modules",
          ".git",
          "dist",
          "build",
          "target",
          ".next",
          "%.lock",
          "%-lock.json",
        },
        layout_config = {
          horizontal = {
            prompt_position = "top",
            preview_width = 0.55,
          },
        },
        sorting_strategy = "ascending",
        -- Performance optimizations
        cache_picker = {
          num_pickers = 5,
        },
        dynamic_preview_title = true,
        results_title = false,
      },
      pickers = {
        find_files = {
          find_command = {
            "fd",
            "--type",
            "f",
            "--hidden",
            "--exclude",
            "node_modules",
            "--exclude",
            ".git",
            "--exclude",
            "dist",
            "--exclude",
            "build",
          },
        },
        live_grep = {
          additional_args = function()
            return { "--hidden", "--glob", "!node_modules/**", "--glob", "!.git/**" }
          end,
        },
      },
    },
  },
}
