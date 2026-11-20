-- Tera templates get a compound `tera.<inner>` filetype (see config/options.lua).
-- Tree-sitter parses them as tera and injects <inner> into template text
-- (queries/tera/injections.scm).

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "tera" } },
    init = function()
      vim.treesitter.query.add_directive("set-tera-inner-lang!", function(_, _, source, _, metadata)
        if type(source) == "number" then
          metadata["injection.language"] = vim.bo[source].filetype:match("^tera%.(.+)$")
        end
      end, { force = true })

      -- conform resolves dotted filetypes per part; keep inner formatters off templates.
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("tera_inner", { clear = true }),
        pattern = "tera.*",
        callback = function(ev)
          vim.b[ev.buf].autoformat = false
        end,
      })
    end,
  },
}
