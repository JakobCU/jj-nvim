return {
  dir = ".",
  name = "cheatsheet",
  config = function()
    local function open_cheatsheet()
      local path = vim.fn.stdpath("config") .. "/CHEATSHEET.md"

      local lines = {}
      for line in io.lines(path) do
        table.insert(lines, line)
      end

      local width = math.floor(vim.o.columns * 0.8)
      local height = math.floor(vim.o.lines * 0.8)
      local row = math.floor((vim.o.lines - height) / 2)
      local col = math.floor((vim.o.columns - width) / 2)

      local buf = vim.api.nvim_create_buf(false, true)
      vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
      vim.bo[buf].modifiable = false
      vim.bo[buf].buftype = "nofile"
      vim.bo[buf].filetype = "markdown"

      local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
        title = " Cheat Sheet ",
        title_pos = "center",
      })

      vim.wo[win].conceallevel = 2
      vim.wo[win].wrap = false
      vim.wo[win].sidescrolloff = 5

      -- Trigger render-markdown on this buffer
      vim.api.nvim_exec_autocmds("FileType", { buffer = buf })

      -- Close with q or Esc
      vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf, silent = true })
      vim.keymap.set("n", "<Esc>", "<cmd>close<CR>", { buffer = buf, silent = true })
    end

    vim.keymap.set("n", "<leader>?", open_cheatsheet, { desc = "Open cheat sheet" })
  end,
}
