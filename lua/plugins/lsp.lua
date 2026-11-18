return {
  {
    "neovim/nvim-lspconfig",

    opts = {
      --diagnostics = {
      -- update_in_insert = true,
      --},
      servers = {
        lua_ls = {},
        vtsls = {},
        pyright = {},
        html = {},
        cssls = {},
        tailwindcss = {},
        gopls = {},
      },
    },
  },
}
