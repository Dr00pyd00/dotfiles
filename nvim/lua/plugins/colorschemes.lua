return {
  {
    "folke/tokyonight.nvim",
    priority = 1000, -- charge avant les autres plugins
    config = function()
      -- COLORSCHEME PAR DEFAUT
      vim.cmd("colorscheme tokyonight-night")
    end,
  },
  { "rebelot/kanagawa.nvim" },
  { "rose-pine/neovim", name = "rose-pine" },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "frappe", -- choix : latte | frappe | macchiato | mocha
        integrations = {
          treesitter = true,
          native_lsp = {
            enabled = true,
            underlines = {
              errors = { "undercurl" },
              hints = { "undercurl" },
              warnings = { "undercurl" },
              information = { "undercurl" },
            },
          },
          cmp = true,
          mason = true,
        },
      })
    end,
  },
  { "ellisonleao/gruvbox.nvim" },
  { "EdenEast/nightfox.nvim" },
}

