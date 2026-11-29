---@diagnostic disable: undefined-global

return {
  {
    "folke/snacks.nvim",

    init = function()
      local function set_header_hl()
        vim.api.nvim_set_hl(0, "SnacksDashboardHeader", {
          fg = "#6B3FA0",
          bold = true,
        })
      end

      set_header_hl()

      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = set_header_hl,
      })
    end,

    opts = {
      dashboard = {
        enabled = true,

        preset = {
          header = [[
 ██████╗ ██╗   ██╗██╗███╗   ███╗
██╔════╝ ██║   ██║██║████╗ ████║
██║  ███╗██║   ██║██║██╔████╔██║
██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
 ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
]],
        },

        sections = {
          { section = "header" },
          {
            pane = 2,
            section = "terminal",
            cmd = "colorscript -e square",
            height = 5,
            padding = 1,
          },
          { section = "keys", gap = 1, padding = 1 },
          {
            pane = 2,
            icon = " ",
            title = "Recent Files",
            section = "recent_files",
            indent = 2,
            padding = 1,
          },
          {
            pane = 2,
            icon = " ",
            title = "Projects",
            section = "projects",
            indent = 2,
            padding = 1,
          },
          {
            pane = 2,
            icon = " ",
            title = "Git Status",
            section = "terminal",
            enabled = function()
              return Snacks.git.get_root() ~= nil
            end,
            height = 5,
            cmd = "git --no-pager diff --stat -B -M -C",
            padding = 1,
            ttl = 5 * 60,
            indent = 3,
          },
          { section = "startup" },
        },
      },

      picker = {
        sources = {
          explorer = {
            hidden = true,
            ignored = true,
          },
        },
      },
    },
  },
}
