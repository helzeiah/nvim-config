return {
  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local db = require("dashboard")
      vim.api.nvim_set_hl(0, "DashboardHeader", { fg = "#d8a657", bold = true }) -- gruvbox yellow/gold
      vim.api.nvim_set_hl(0, "DashboardKey", { fg = "#ea6962", bold = true })    -- gruvbox red - makes keys pop
      vim.api.nvim_set_hl(0, "DashboardDesc", { fg = "#d4be98" })                -- gruvbox fg/cream
      vim.api.nvim_set_hl(0, "DashboardIcon", { fg = "#a9b665" })                -- gruvbox green
      -- HELZEIAH with drop shadows on bottom-right of each letter
      -- Light source: top-left, shadows: bottom-right using ░
      local header = {
        '',
        '',
        [[                               ..                          .                             ]],
        [[   .uef^"░              x .d88"░                          @88>░               .uef^"░    ]],
        [[ :d88E░                  5888R░       ..                  %8P░              :d88E░       ]],
        [[ `888E░           .u░    '888R░     .@88i░       .u░       .░         u░    `888E░       ]],
        [[  888E░.z8k░   ud8888.░   888R░    ""%888>░   ud8888.░  .@88u░    us888u.░  888E░.z8k░   ]],
        [[  888E~?888L░:888'8888.░  888R░      '88%░  :888'8888.░''888E`░.@88░"8888"░ 888E~?888L░  ]],
        [[  888E░ 888E░d888░'88%"░  888R░    ..dILr~`░d888░'88%"░  888E░ 9888░ 9888░  888E░ 888E░  ]],
        [[  888E░ 888E░8888.+"░     888R░   '".-%88b░ 8888.+"░     888E░ 9888░ 9888░  888E░ 888E░  ]],
        [[  888E░ 888E░8888L░       888R░    @░ '888k░8888L░       888E░ 9888░ 9888░  888E░ 888E░  ]],
        [[  888E░ 888E░'8888c.░.+░ .888B░.░ 8F░  8888░'8888c.░.+░  888&░ 9888░ 9888░  888E░ 888E░  ]],
        [[ m888N=░888>░ "88888%░   ^*888%░ '8░   8888░ "88888%░    R888"░"888*""888"░m888N=░888>░  ]],
        [[  `Y"░  888░    "YP'░      "%░   '8░   888F░   "YP'░      ""░   ^Y"░  ^Y'░  `Y"░  888░   ]],
        [[       J88"░                      %k░ <88F░                                      J88"░   ]],
        [[       @%░                         "+:*%`░                                       @%░     ]],
        [[     :"░                                                                        :"░      ]],
        '',
        '',
      }
      db.setup({
        theme = "doom",
        config = {
          header = header,
          center = {
            {
              icon = "󰈞  ",
              icon_hl = "DashboardIcon",
              desc = "find file",
              desc_hl = "DashboardDesc",
              key = "f",
              key_hl = "DashboardKey",
              key_format = " %s",
              action = "Telescope find_files",
            },
            {
              icon = "󰷊  ",
              icon_hl = "DashboardIcon",
              desc = "recent files",
              desc_hl = "DashboardDesc",
              key = "r",
              key_hl = "DashboardKey",
              key_format = " %s",
              action = "Telescope oldfiles",
            },
            {
              icon = "󰍉  ",
              icon_hl = "DashboardIcon",
              desc = "live grep",
              desc_hl = "DashboardDesc",
              key = "g",
              key_hl = "DashboardKey",
              key_format = " %s",
              action = "Telescope live_grep",
            },
            {
              icon = "  ",
              icon_hl = "DashboardIcon",
              desc = "config",
              desc_hl = "DashboardDesc",
              key = "c",
              key_hl = "DashboardKey",
              key_format = " %s",
              action = "Telescope find_files cwd=" .. vim.fn.stdpath("config"),
            },
            {
              icon = "󰒲  ",
              icon_hl = "DashboardIcon",
              desc = "lazy",
              desc_hl = "DashboardDesc",
              key = "l",
              key_hl = "DashboardKey",
              key_format = " %s",
              action = "Lazy",
            },
            {
              icon = "󰩈  ",
              icon_hl = "DashboardIcon",
              desc = "quit",
              desc_hl = "DashboardDesc",
              key = "q",
              key_hl = "DashboardKey",
              key_format = " %s",
              action = "qa",
            },
          },
          footer = {
            "helzeiah.nvim"
          },
          vertical_center = true,
        },
      })
    end,
  },
}
