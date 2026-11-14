-- Local obsidian-sync.nvim: Obsidian (reading view, with images) follows the Neovim cursor.
-- Needs the "Neovim Sync" plugin enabled in the vault; see markdown-editor-new/README.md.
-- Only acts on Markdown files inside a vault (a folder with .obsidian). Commands: :ObsidianSync status|on|off|now|autosave
return {
  dir = vim.fn.expand("~/Projects/App-Productivity/markdown-editor-new/neovim"),
  name = "obsidian-sync.nvim",
  main = "obsidian_sync",
  ft = "markdown",
  cmd = "ObsidianSync",
  opts = {
    -- Write the buffer shortly after each change so Obsidian shows what you type.
    -- Uses :noautocmd, so formatters and other BufWrite hooks do not run mid-sentence.
    autosave = { enabled = true, debounce_ms = 600, insert = true },
  },
}
