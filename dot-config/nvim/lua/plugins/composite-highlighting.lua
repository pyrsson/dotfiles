return {
  {
    "eggplannt/composite-highlighting.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      require("composite-highlighting").setup({
        languages = {
          { parser = "gotmpl", extension = "tmpl" },
        },
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "gotmpl" } },
  },
}
