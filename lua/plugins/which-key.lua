return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  config = function()
    local wk = require("which-key")
    wk.setup()
    wk.add({
      { "<leader>g", group = "Git / Go to" },
      { "<leader>f", group = "Find" },
      { "<leader>c", group = "Code" },
      { "<leader>b", group = "Buffers" },
    })
  end,
}
