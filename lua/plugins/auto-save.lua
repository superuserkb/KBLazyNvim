return {
  "Pocco81/auto-save.nvim",
  event = "BufReadPost",
  config = function()
    require("auto-save").setup {
      enabled = true, -- start enabled
      execution_message = {
        message = function()
          return ("AutoSave: saved at " .. vim.fn.strftime("%H:%M:%S"))
        end,
        dim = 0.18, -- dim message
        cleaning_interval = 1250,
      },
      trigger_events = { "InsertLeave", "TextChanged" }, -- save on these events
      conditions = {
        exists = true,
        modifiable = true,
      },
      write_all_buffers = false,
      debounce_delay = 135,
    }
  end,
}
