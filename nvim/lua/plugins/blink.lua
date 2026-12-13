return {
  {
    "saghen/blink.cmp",
    opts = {
      keymap = {
        preset = "super-tab",
      },

      completion = {
        menu = {
          border = "rounded",
          max_height = 12,
          scrollbar = true,
        },

        ghost_text = {
          enabled = false,
        },

        documentation = {
          auto_show = false,
          window = {
            border = "rounded",
            max_width = 70,
            max_height = 20,
            scrollbar = true,
          },
        },
      },

      signature = {
        enabled = true,
        window = {
          border = "rounded",
          scrollbar = true,
        },
      },
    },
  },
}
