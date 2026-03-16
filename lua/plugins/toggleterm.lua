return {
  'akinsho/toggleterm.nvim',
  version = "*",
  opts = {
    direction = "float",
    float_opts = {
      border = "curved",
    },
    open_mapping = nil,
  },
  keys = {
    { "<leader><CR>", "<CMD>ToggleTerm direction=float<CR>", desc = "Toggle floating terminal" },
    { "<leader><CR>", "<CMD>ToggleTerm direction=float<CR>", mode = "t", desc = "Toggle floating terminal" },
  },
}
