return {
   {
      'chrisgrieser/nvim-various-textobjs',
      ft = 'python',
      event = 'UIEnter',
      opts = { keymaps = { useDefaults = true } },
   },
   {
      'mbbill/undotree',
      event = 'VeryLazy',
      config = function()
         vim.keymap.set('n', '<leader>u', vim.cmd.UndotreeToggle, { desc = ' Undotree toggle' })
      end,
   },
   {
      'windwp/nvim-autopairs',
      event = 'InsertEnter',
      dependencies = { 'hrsh7th/nvim-cmp' },
      config = function()
         require('nvim-autopairs').setup {}
         local cmp_autopairs = require 'nvim-autopairs.completion.cmp'
         local cmp = require 'cmp'
         cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())
      end,
   },
   { -- Collection of various small independent plugins/modules
      'echasnovski/mini.nvim',
      config = function()
         -- Better Around/Inside textobjects
         --
         -- Examples:
         --  - va)  - [V]isually select [A]round [)]paren
         --  - yinq - [Y]ank [I]nside [N]ext [Q]uote
         --  - ci'  - [C]hange [I]nside [']quote
         require('mini.ai').setup { n_lines = 500 }

         -- Add/delete/replace surroundings (brackets, quotes, etc.)
         --
         -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
         -- - sd'   - [S]urround [D]elete [']quotes
         -- - sr)'  - [S]urround [R]eplace [)] [']
         -- require('mini.surround').setup()
      end,
   },
   {
      'folke/snacks.nvim',
      priority = 1000,
      lazy = false,
      ---@type snacks.Config
      opts = {
         -- your configuration comes here
         -- or leave it empty to use the default settings
         -- refer to the configuration section below
         bigfile = { enabled = true },
         quickfile = { enabled = true },
         gitbrowse = { enabled = true },
         image = {},
         lazygit = { enabled = true },
         terminal = {
            enabled = true,
            reuse = true,
            win = {
               type = 'float',
               border = 'rounded',
               width = 100,
               height = 30,
               title = 'Terminal',
            },
         },

         scroll = {
            enabled = true,
            animate = {
               duration = { step = 15, total = 80 },
               easing = 'linear',
            },
         },
      },

      keys = function()
         local snacks = require 'snacks'
         return {
            {
               '<leader>cR',
               function()
                  snacks.rename.rename_file()
               end,
               desc = 'Rename File',
            },
            {
               '<leader>gg',
               function()
                  snacks.lazygit.open()
               end,
               desc = 'Open LazyGit',
            },
            {
               '<leader>tt',
               function()
                  snacks.terminal.toggle()
               end,
               desc = 'Open terminal',
            },
            {
               '<leader>zz',
               function()
                  require('snacks').zen()
               end,
               desc = 'Toggle Zen Mode',
            },
         }
      end,
   },
   {
      'ahmedkhalf/project.nvim',
      event = 'VeryLazy',
      config = function()
         require('project_nvim').setup {
            -- manual_mode = true,
            silent_chdir = true,
            show_hidden = false,
            detection_methods = { 'lsp', 'pattern' },
            patterns = { '>projects', '.git', 'Makefile' },
         }
      end,
   },
   {
      'lervag/vimtex',
      lazy = false,
      init = function()
         vim.g.vimtex_view_method = 'zathura'
         vim.g.vimtex_compiler_method = 'latexmk'
         vim.g.vimtex_compiler_clean_on_exit = 1
         vim.g.vimtex_quickfix_mode = 0
      end,
   },
   {
      'zk-org/zk-nvim',
      name = 'zk',
      dependencies = { 'nvim-telescope/telescope.nvim' },
      ft = 'markdown',
      cmd = {
         'ZkNotes',
         'ZkNew',
         'ZkNewFromTitleSelection',
         'ZkNewFromContentSelection',
         'ZkCd',
         'ZkIndex',
         'ZkTags',
         'ZkMatch',
         'ZkBacklinks',
         'ZkLinks',
         'ZkFollowLink',
         'ZkAlias',
         'ZkInsertLink',
         'ZkInsertLinkAtSelection',
      },
      opts = {
         -- Can be "telescope", "fzf", "fzf_lua", "minipick", "snacks_picker",
         -- or select" (`vim.ui.select`).
         -- NOTE: "fzf" here means the classic vim-fzf plugin (fzf#wrap), NOT
         -- telescope-fzf-native -- since only Telescope is installed, use
         -- its native picker instead.
         picker = 'telescope',

         lsp = {
            -- `config` is passed to `vim.lsp.start(config)`
            config = {
               name = 'zk',
               cmd = { 'zk', 'lsp' },
               filetypes = { 'markdown' },
               -- on_attach = ...
               -- etc, see `:h vim.lsp.start()`
            },

            -- automatically attach buffers in a zk notebook that match the given filetypes
            auto_attach = {
               enabled = true,
            },
         },

         tags = {
            -- Configure how multiple tags should be combined in a ZkTags search
            -- Can be "AND" or "OR"
            multi_select_strategy = 'AND',
         },
      },
      config = function(_, opts)
         require('zk').setup(opts)
         pcall(require('telescope').load_extension, 'zk')
      end,
      keys = {
         { '<leader>zn', '<cmd>ZkNotes<cr>', desc = ' [Z]k [N]otes' },
         { '<leader>zN', '<cmd>ZkNew { title = vim.fn.input("Title: ") }<cr>', desc = ' [Z]k [N]ew note' },
         { '<leader>zt', '<cmd>ZkTags<cr>', desc = ' [Z]k [T]ags' },
         { '<leader>zb', '<cmd>ZkBacklinks<cr>', desc = ' [Z]k [B]acklinks (this note)' },
         { '<leader>zl', '<cmd>ZkLinks<cr>', desc = ' [Z]k [L]inks (this note)' },
         {
            '<leader>zf',
            "<cmd>'<,'>ZkMatch<cr>",
            mode = 'v',
            desc = ' [Z]k [F]ind notes matching selection',
         },
      },
   },
}
