local function tui(cmd)
  return function()
    Snacks.terminal.toggle(cmd, {
      cwd = LazyVim.root(),
      win = {
        style = "float",
        border = "rounded",
        width = 0.95,
        height = 0.90,
        on_buf = function(self)
          vim.keymap.set("t", "<M-q>", function()
            self:hide()
          end, { buffer = self.buf, desc = "Hide (keep running)" })
        end,
      },
    })
  end
end

return {
  { "kdheepak/lazygit.nvim", keys = { { "<leader>gg", false } } },
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>gg", tui("lazygit"), desc = "Lazygit (persistent)" },
      { "<leader>hh", tui("lazyfetch"), desc = "LazyFetch (persistent)" },
      { "<leader>db", tui({ "lazysql", vim.env.DATABASE_URL }), desc = "LazySQL (persistent)" },
    },
  },
}
