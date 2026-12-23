return {
  "saghen/blink.cmp",
  opts = {
    -- Enter only accepts an explicitly selected candidate.
    completion = { list = { selection = { preselect = false } } },
    keymap = {
      ["<CR>"] = { "accept", "fallback" },
      ["<Tab>"] = {
        "select_and_accept",
        "snippet_forward",
        function(cmp)
          local col = vim.fn.col(".") - 1
          if col > 0 and vim.api.nvim_get_current_line():sub(col, col):match("%S") then
            return cmp.show_and_insert_or_accept_single()
          end
        end,
        "fallback",
      },
    },
  },
}
