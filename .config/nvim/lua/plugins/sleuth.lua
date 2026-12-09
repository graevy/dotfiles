local api = vim.api

return {
  "tpope/vim-sleuth",
  event = { "BufReadPre", "BufNewFile" },
  init = function()
    -- sleuth leaves 'tabstop' alone when it cleanly detects spaces,
    -- but mixed files get a hardcoded 8 (s:Guess in plugin/sleuth.vim).
    -- b:sleuth_defaults replaces the hardcode and doubles as the empty-case fallback.
    -- shiftwidth is spelled out to keep it nonzero: left implicit, sleuth fills in 0 and
    -- that trips a branch in s:Apply which rewrites a detected shiftwidth into tabstop?
    api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
      pattern = "*",
      group = api.nvim_create_augroup("SleuthDefaults", { clear = true }),
      callback = function(args)
        vim.b[args.buf].sleuth_defaults = "shiftwidth=3 tabstop=3 noexpandtab"
      end,
    })
  end,
}
