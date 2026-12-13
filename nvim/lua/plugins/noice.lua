return {
  {
    "folke/noice.nvim",
    opts_extend = { "routes" },
    opts = {
      presets = {
        lsp_doc_border = true,
      },
      lsp = {
        signature = {
          enabled = false,
        },
        hover = {
          enabled = true,
        },
      },
      routes = {
        {
          filter = {
            event = "lsp",
            kind = "progress",
            any = {
              { find = "pyright" },
              { find = "basedpyright" },
            },
          },
          opts = { skip = true },
        },
      },
    },
  },
}
