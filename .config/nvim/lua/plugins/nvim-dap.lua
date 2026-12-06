return {
  "mfussenegger/nvim-dap",
  event = "VeryLazy",
  config = function()
    local dap = require("dap")
    for _, file in ipairs(vim.api.nvim_get_runtime_file("lua/adapters/*.lua", true)) do
      local name = vim.fn.fnamemodify(file, ":t:r")
      local ok, err = pcall(function() require("adapters." .. name)(dap) end)
      if not ok then
        vim.notify(("dap-langs.%s failed: %s"):format(name, err), vim.log.levels.WARN)
      end
    end
  end,
}
