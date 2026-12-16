return {
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
  },
  {
    "mizlan/iswap.nvim",
    event = "VeryLazy",
    keys = {
      { "<leader>ss", "<cmd>ISwap<cr>", desc = "iswap: Swap Arguments" },
    },
  },
}
