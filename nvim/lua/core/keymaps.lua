--
-- vim.keymap.set("mode", "touche", action, { desc = "description" } )
-- mode => mode nvim : normal, visual etc 
-- touche => combinaison de touches 
-- action => ce que ca fait
-- desc => explication perso
--
--




-- Diagnostics
vim.keymap.set("n", "<leader>E", vim.diagnostic.open_float, { desc = "Erreur Python" })

-- Terminal
vim.keymap.set("n", "<leader>t", function()
  vim.cmd("botright split")
  vim.cmd("terminal")
end, { desc = "Terminal" })

-- Autocompletion : active/desactive pour le type de fichier courant
-- (on passe par setup.filetype car il est prioritaire sur le setup global,
-- cf. python/js/ts dans plugins/cmp.lua)
vim.keymap.set("n", "<leader>C", function()
  local cmp = require("cmp")
  local ft = vim.bo.filetype
  local actif = cmp.get_config().completion.autocomplete
  cmp.setup.filetype(ft, {
    completion = {
      autocomplete = not actif and { cmp.TriggerEvent.TextChanged } or false,
    },
  })
  print("Complétion " .. (actif and "OFF" or "ON") .. " (" .. ft .. ")")
end, { desc = "Toggle complétion" })


-- Surlignage cursor
vim.keymap.set("n", "<leader>0", function()
    vim.opt.cursorline = not vim.opt.cursorline:get()
end, { desc = "Toggle cursorline" } )
    
-- Go to definition in vertical split
vim.keymap.set("n", "gs", function()
  vim.cmd("vsplit")
  vim.lsp.buf.definition()
end, { desc = "Go to definition (vsplit)" })
 


