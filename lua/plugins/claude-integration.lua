-- Optional Claude Code integration enhancements
-- This adds telescope pickers and commands for working with Claude rules and runbooks

return {
  {
    "nvim-telescope/telescope.nvim",
    optional = true,
    keys = {
      -- Quickly browse Claude rules
      {
        "<leader>scr",
        function()
          local claude = require("utils.claude")
          require("telescope.builtin").find_files({
            prompt_title = "Claude Rules",
            cwd = claude.claude_dir .. "/rules",
            previewer = true,
          })
        end,
        desc = "Search Claude rules",
      },
      -- Quickly browse runbooks
      {
        "<leader>scb",
        function()
          local claude = require("utils.claude")
          require("telescope.builtin").find_files({
            prompt_title = "Runbooks",
            cwd = claude.runbook_dir,
            previewer = true,
          })
        end,
        desc = "Search runbooks",
      },
      -- Grep through runbooks
      {
        "<leader>scg",
        function()
          local claude = require("utils.claude")
          require("telescope.builtin").live_grep({
            prompt_title = "Search in Runbooks",
            cwd = claude.runbook_dir,
          })
        end,
        desc = "Grep runbooks",
      },
    },
  },

  -- Add which-key descriptions
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>sc", group = "claude" },
      },
    },
  },
}
