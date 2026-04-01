return {
  "Pocco81/auto-save.nvim",
  config = function()
    require("auto-save").setup({
      enabled = true, -- ativar o auto-save
      execution_message = {
        message = function() return ("AutoSave: salvo em " .. vim.fn.strftime("%H:%M:%S")) end,
        dim = 0.18, -- cor da mensagem
        side = "right",
      },
      trigger_events = { "InsertLeave", "TextChanged" }, -- eventos que disparam o save
      condition = function(buf)
        local fn = vim.fn
        local utils = require("auto-save.utils.data")
        -- não salvar se o arquivo não tiver nome ou for um arquivo especial
        if fn.getbufvar(buf, "&modifiable") == 1 and utils.not_in(fn.getbufvar(buf, "&filetype"), {}) then
          return true
        end
        return false
      end,
    })
  end,
}

