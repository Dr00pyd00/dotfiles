return {
  "hrsh7th/nvim-cmp",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
  },
  config = function()
    local cmp = require("cmp")
    cmp.setup({
      completion = {
        autocomplete = false,
      },
      preselect = cmp.PreselectMode.None, -- rien de choisi d'avance par le LSP
      mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-d>"] = cmp.mapping.scroll_docs(4),  -- defile la doc vers le bas
        ["<C-u>"] = cmp.mapping.scroll_docs(-4), -- et vers le haut
        -- select = false : Entree ne valide que si on a choisi avec Tab,
        -- sinon simple retour a la ligne
        ["<CR>"] = cmp.mapping.confirm({ select = false }),
        ["<Tab>"] = cmp.mapping.select_next_item(),
        ["<S-Tab>"] = cmp.mapping.select_prev_item(),
        ["<C-n>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          else
            fallback()
          end
        end, { "i" }),
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "buffer" },
        { name = "path" },
      }),
    })

    cmp.setup.filetype({ "python", "javascript", "typescript" }, {
      completion = {
        autocomplete = { cmp.TriggerEvent.TextChanged },
      },
    })
  end,
}
