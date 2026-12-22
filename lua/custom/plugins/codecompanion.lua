local utils = require 'config.utils'

return {
  {
    'olimorris/codecompanion.nvim',
    cond = utils.ollama_is_running,
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-treesitter/nvim-treesitter',
    },
    config = function()
      require('codecompanion').setup {
        adapters = {
          http = {
            ollama = function()
              return require('codecompanion.adapters').extend('ollama', {
                schema = {
                  model = {
                    default = 'qwen3.5:4b',
                  },
                },
              })
            end,
          },
        },
        strategies = {
          chat = { adapter = 'ollama' },
          inline = { adapter = 'ollama' },
        },
        display = {
          chat = {
            window = {
              layout = 'vertical',
              width = 0.35,
            },
          },
        },
      }
    end,
    keys = {
      { '<leader>ac', '<cmd>CodeCompanionChat Toggle<cr>', desc = '[A]I [C]hat toggle' },
      { '<leader>ai', '<cmd>CodeCompanion<cr>', desc = '[A]I [I]nline prompt', mode = { 'n', 'v' } },
      { '<leader>aa', '<cmd>CodeCompanionActions<cr>', desc = '[A]I [A]ctions', mode = { 'n', 'v' } },
    },
  },
}
