return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  config = function()
    -- installe les parsers voulus (API de la branche main)
    vim.g.ts_parsers = {
      "c", "cpp", "python", "lua", "bash", "vim", "vimdoc", "markdown", "html", "css",
      "javascript", "typescript",
    }
    -- pas en mode --headless : nvim se fermerait avant la fin et laisserait un
    -- parser a moitie installe (install.sh s'en occupe et attend la fin)
    if #vim.api.nvim_list_uis() > 0 then
      require("nvim-treesitter").install(vim.g.ts_parsers)
    end

    -- démarre treesitter (highlight + folding) sur ces filetypes
    vim.api.nvim_create_autocmd("FileType", {
      pattern = {
        "c", "cpp", "python", "lua", "bash", "sh", "vim", "markdown", "html", "css",
        "javascript", "typescript",
      },
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
