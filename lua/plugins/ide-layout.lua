-- "File-viewer" style IDE layout: neo-tree explorer docked on the left (git status
-- woven into the tree, like the file viewer), the editor filling the right, opened
-- automatically on startup.
--
--   +----------------+--------------------------+
--   | Explorer       |                          |
--   | neo-tree files |     editor (main pane)    |
--   | (git woven in) |   read / edit files       |
--   +----------------+--------------------------+
--
-- Git history/changes are one keypress away (LazyVim defaults):
--   <leader>gg  lazygit  — full git UI: commit history, diffs, staging, branches
--   <leader>ge  flip the sidebar to neo-tree's git-changes (git_status) source
--   <leader>e   toggle the explorer
--
-- (neo-tree shows only ONE source per side, so a persistent tree + git panel
-- stacked in the same column isn't possible natively — see the chat for options.)

return {
  -- Make neo-tree THE explorer and stop snacks.explorer from also hijacking dirs
  -- (otherwise `nvim .` opens both and the layout fights itself).
  {
    "folke/snacks.nvim",
    opts = { explorer = { replace_netrw = false } },
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      close_if_last_window = false,
      window = { position = "left", width = 36 },
      filesystem = {
        follow_current_file = { enabled = true }, -- highlight the file you're editing
        use_libuv_file_watcher = true, -- live-refresh on external changes
        hijack_netrw_behavior = "open_current", -- `nvim .` opens neo-tree
      },
    },
    init = function()
      -- Open the explorer on startup, then land in the editor pane.
      vim.api.nvim_create_autocmd("VimEnter", {
        group = vim.api.nvim_create_augroup("ide_layout_open", { clear = true }),
        callback = function()
          vim.schedule(function()
            pcall(function()
              require("neo-tree.command").execute({
                source = "filesystem",
                action = "show",
                position = "left",
              })
            end)
            pcall(vim.cmd, "wincmd l")
          end)
        end,
      })
    end,
  },
}
