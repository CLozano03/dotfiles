return {
   {
      'ThePrimeagen/harpoon',
      branch = 'harpoon2',
      event = 'VeryLazy',
      dependencies = { 'nvim-lua/plenary.nvim' },
      opts = {},
      config = function(_, opts)
         local harpoon = require 'harpoon'
         harpoon:setup(opts)

         local map = vim.keymap.set
         local list = harpoon:list()

         map('n', '<leader>a', function()
            list:add()
         end, { desc = 'Harpoon Add file' })
         map('n', '<C-e>', function()
            harpoon.ui:toggle_quick_menu(list)
         end, { desc = 'Harpoon Menu' })
         map('n', '<A-h>', function()
            list:select(1)
         end, { desc = 'Harpoon 1' })
         map('n', '<A-j>', function()
            list:select(2)
         end, { desc = 'Harpoon 2' })
         map('n', '<A-k>', function()
            list:select(3)
         end, { desc = 'Harpoon 3' })
         map('n', '<A-l>', function()
            list:select(4)
         end, { desc = 'Harpoon 4' })
         map('n', '<C-p>', function()
            list:prev()
         end, { desc = 'Harpoon Prev' })
         map('n', '<C-n>', function()
            list:next()
         end, { desc = 'Harpoon Next' })
      end,
   },

   {
      -- Better navigation between tmux panes and vim splits
      'christoomey/vim-tmux-navigator',
      lazy = false,
   },

   {

      'stevearc/oil.nvim',
      lazy = false,
      opts = {
         default_file_explorer = true,
         view_options = {
            show_hidden = true,
         },
         float = {
            padding = 2,
            max_width = 100,
            max_height = 30,
            border = 'rounded',
            win_options = {
               winblend = 0,
            },
         },

         use_default_keymaps = true,
         view = 'float',
         keymaps = {
            ['q'] = 'actions.close',
            ['<Esc>'] = 'actions.close',
         },
      },
      keys = {
         { '-', '<cmd>Oil --float<CR>', mode = 'n', desc = 'Open floating oil' },
      },
   },
   {
      'nvim-telescope/telescope-project.nvim',
      dependencies = {
         'nvim-telescope/telescope.nvim',
      },
   },
   {
      'ThePrimeagen/vim-be-good',
      cmd = 'VimBeGood',
   },
   {
      'Weyaaron/nvim-training',
      event = 'VeryLazy',
      pin = true,
   },

   {
      'lervag/vimtex',
      lazy = false, -- we don't want to lazy load VimTeX
      -- tag = "v2.15", -- uncomment to pin to a specific release
      init = function()
         -- VimTeX configuration goes here, e.g.
         vim.g.vimtex_view_method = 'zathura'
         vim.g.vimtex_quickfix_mode = 2
         vim.g.vimtex_quickfix_open_on_warning = 0
      end,
   },

   {
      'obsidian-nvim/obsidian.nvim',
      version = '*', -- use latest release, remove to use latest commit
      ---@module 'obsidian'
      ---@type obsidian.config
      opts = {
         legacy_commands = false, -- this will be removed in 4.0.0
         workspaces = {
            {
               name = 'aikb',
               path = '~/Documents/projects/ai-knowledge-base/',
            },
         },
      },
   },
}
