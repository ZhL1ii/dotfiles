return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = {
        enabled = false,
      },

      servers = {
        ["*"] = {
          keys = {
            {
              "K",
              function()
                vim.lsp.buf.hover({
                  border = "rounded",
                  max_height = 30,
                  max_width = 80,
                })
              end,
              desc = "Hover Documentation",
            },
          },
        },
        gopls = {
          settings = {
            gopls = {
              analyses = {
                ST1000 = false,
                ST1020 = false,
                ST1021 = false,
                ST1022 = false,
              },
              ui = {
                completion = {
                  usePlaceholders = false,
                },
              },
            },
          },
        },
      },
    },
  },
}
