-- templ (github.com/a-h/templ): Go's HTML templating language. It isn't a LazyVim
-- extra, so wire up the four pieces by hand: filetype detection, the treesitter
-- parser, the templ LSP, and `templ fmt` formatting. (gopls itself comes from the
-- lang.go extra; the templ LSP delegates to it for the Go expressions in a .templ.)

-- *.templ -> filetype "templ" (runs at startup, before any file opens).
vim.filetype.add({ extension = { templ = "templ" } })

return {
  -- Treesitter parser for templ (gives Go/HTML/CSS/JS injection-aware highlighting).
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "templ" } },
  },

  -- LSP: the templ language server ships inside the `templ` binary (`templ lsp`),
  -- which is already on your PATH (~/go/bin/templ). lspconfig knows this server.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- mason = false: use the `templ` binary already on your PATH (~/go/bin/templ),
        -- so LazyVim enables it directly instead of waiting on a mason install.
        templ = { mason = false },
      },
    },
  },

  -- Format with `templ fmt` (conform has a built-in templ formatter). LazyVim wires
  -- conform to format-on-save.
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        templ = { "templ" },
      },
    },
  },
}
