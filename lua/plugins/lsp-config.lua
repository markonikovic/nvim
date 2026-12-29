return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "ts_ls", "astro", "emmet_language_server" },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      vim.lsp.config("emmet_language_server", {
        filetypes = {
          "css",
          "eruby",
          "html",
          "javascript",
          "javascriptreact",
          "less",
          "sass",
          "scss",
          "pug",
          "typescriptreact",
        },
        -- Options mirror VS Code's Emmet configuration:
        -- https://visualstudio.com
        -- preferences: https://emmet.io
        -- syntaxProfiles: https://emmet.io
        -- variables: https://docs.emmet.io/customization/snippets/#variables
        init_options = {
          ---@type table<string, string>
          includeLanguages = {},
          ---@type string[]
          excludeLanguages = {},
          ---@type string[]
          extensionsPath = {},
          ---@type table<string, any>
          preferences = {},
          ---@type boolean Defaults to `true`
          showAbbreviationSuggestions = true,
          ---@type "always" | "never" Defaults to `"always"`
          showExpandedAbbreviation = "always",
          ---@type boolean Defaults to `false`
          showSuggestionsAsSnippets = false,
          ---@type table<string, any>
          syntaxProfiles = {},
          ---@type table<string, string>
          variables = {},
        },
      })

      vim.lsp.enable({ "lua_ls", "ts_ls", "astro", "emmet_language_server" })

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
        end,
      })

      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })
    end,
  },
}

