return {
  {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.8',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      local builtin = require('telescope.builtin')
      vim.keymap.set('n', '<C-p>', builtin.find_files, { desc = 'Telescope find files' })
      -- vim.keymap.set('n', '<C-S-f>', builtin.live_grep, { desc = 'Telescope live grep' })
      -- vim.keymap.set('n', '<C-S-p>', builtin.commands, { desc = 'Telescope commands' })
      -- vim.keymap.set('n', '<C-b>', builtin.buffers, { desc = 'Telescope buffers' })
      -- vim.keymap.set('n', '<C-S-o>', builtin.symbols, { desc = 'Telescope symbols' })
    end
  },
  {
    'nvim-telescope/telescope-ui-select.nvim',
    config = function()
      require("telescope").setup({
        defaults = {
          file_ignore_patterns = {
            "node_modules/.*"
          },
          dynamic_preview_title = true,
          results_title = false,
          sorting_strategy = "ascending",
        },
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown {
            }
          }
        }
      })
      -- To get ui-select loaded and working with telescope, you need to call
      -- load_extension, somewhere after setup function:
      require("telescope").load_extension("ui-select")
    end
  },
  {
    "andrew-george/telescope-themes",
		config = function()
			require("telescope").load_extension("themes")
		end,
  }
}
