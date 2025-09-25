return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  lazy = false,
  config = function()
    require("neo-tree").setup({
      filesystem = {
        uses_libuv_file_watcher = true,
        filtered_items = {
          visible = true,
        }
      }
    })
    vim.keymap.set('n', '<leader>b', ':Neotree filesystem focus left<CR>', { desc = 'Neotree focus left' })
  end
}
