return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  config = function()
    local telescope = require("telescope")

    telescope.setup({
      defaults = {
        vimgrep_arguments = {
          "rg",
          "--color=never",
          "--no-heading",
          "--with-filename",
          "--line-number",
          "--column",
          "--smart-case",

          -- common "why isn't it finding it" fixes:
          "--hidden",     -- include dotfiles
          "--no-ignore",  -- don't respect .gitignore/.ignore
          "--follow",     -- follow symlinks (optional but often helpful)
        },
        -- optional: don't spam these directories (customize/remove as you like)
        file_ignore_patterns = {
          "node_modules/",
          ".git/",
        },
      },
    })
  end,
}

