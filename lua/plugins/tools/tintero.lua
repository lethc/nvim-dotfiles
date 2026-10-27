-- Local Tintero companion: same TickTick engine with or without the desktop GUI.
return {
  dir = vim.fn.expand("~/Projects/App-Productivity/markdown-editor/nvim"),
  name = "tintero.nvim",
  lazy = false,
  main = "tintero",
  opts = {
    command = { "bash", vim.fn.expand("~/Projects/App-Productivity/markdown-editor/scripts/ticktick-nvim.sh") },
    roots = { vim.fn.expand("~/Home") },
    keymap = "<leader>nt",
  },
}
