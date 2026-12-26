local map_array = require("utils.keymap").map_array

local BLINK_CMP_ACTIONS = {
  {
    key = '<F4>',
    mode = 'i',
    desc = 'Toggle blink.cmp autocomplete',
    fn = function()
      local cmp = require('blink.cmp')

      if vim.b.completion == false then
        vim.b.completion = nil -- вернуть дефолтное поведение
        vim.notify('blink-cmp: автодополнение включено')
      else
        vim.b.completion = false -- автопоказ выключен (для текущего буфера)
        cmp.hide()               -- и сразу закрыть открытое окно
        vim.notify('blink-cmp: автодополнение выключено')
      end
    end,
  },
}

map_array(BLINK_CMP_ACTIONS)
