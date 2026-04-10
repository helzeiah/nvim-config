return {
  {
    'nvim-telescope/telescope.nvim',
    tag = 'v0.2.0',
    dependencies = { 'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
    },
    config = function()
      require('telescope').setup {
        extensions = {
          fzf = {}
        }
      }

      require('telescope').load_extension('fzf')
      local builtin = require 'telescope.builtin'
      vim.keymap.set("n", "<space>sh", builtin.help_tags, { desc = '[S}earch [H]elp' })
      vim.keymap.set("n", "<space>sf", builtin.find_files, { desc = '[S]earch [F]iles' })
      vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
      vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })

      vim.keymap.set("n", "<space>sn", function()
        builtin.find_files {
          cwd = vim.fn.stdpath("config")
        }
      end, { desc = '[S]earch [N]eovim files' })
      vim.keymap.set("n", "<space>sa", function()
          builtin.find_files({ no_ignore = true })
      end, { desc = '[S]earch [A]ll files'} )
    end
  }
}
