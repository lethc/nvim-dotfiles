-- Local obsidian-sync.nvim (markdown-editor-new):
--   * Obsidian (reading view, with images) follows the Neovim cursor.
--   * <leader>nt opens the TickTick menu for the current note: create a task (title from an alias or the
--     file name), bind to an existing one, complete, pull changes. Needs a token: the menu offers to set it.
--   * <leader>nf opens the Flashcards menu: generate flashcards from the note with an OpenRouter model (asks how
--     many and, optionally, on which topic; sends the note's images to vision models; code notes get code-style
--     cards), review them and save the chosen ones in the note's "## Flashcards" section. The menu can also pick a
--     random free model. Needs an OpenRouter key and a model: the menu offers to set both the first time.
-- Only acts on Markdown files inside a vault (a folder with .obsidian).
-- Commands: :ObsidianSync status|on|off|now|autosave,  :TickTick [create|bind|complete|pull|open|token|status]
--           and :Flashcards [generate|model|random|settings|key|status]
return {
  dir = vim.fn.expand("~/Projects/App-Productivity/markdown-editor-new/neovim"),
  name = "obsidian-sync.nvim",
  main = "obsidian_sync",
  ft = "markdown",
  cmd = { "ObsidianSync", "TickTick", "Flashcards" },
  keys = {
    {
      "<leader>nt",
      function()
        require("obsidian_sync.ticktick").menu()
      end,
      desc = "TickTick: menu for this note",
    },
    {
      "<leader>nf",
      function()
        require("obsidian_sync.flashcards").menu()
      end,
      desc = "Flashcards: AI menu for this note",
    },
  },
  opts = {
    -- Write the buffer shortly after each change so Obsidian shows what you type.
    -- Uses :noautocmd, so formatters and other BufWrite hooks do not run mid-sentence.
    autosave = { enabled = true, debounce_ms = 600, insert = true },
    ticktick = {
      -- The mapping above (lazy "keys") owns <leader>nt, so the plugin does not define it again.
      keymap = false,
      -- "auto" picks Snacks if installed, then Telescope, then vim.ui.select.
      picker = "auto",
    },
    flashcards = {
      -- Same here: the lazy "keys" entry above owns <leader>nf.
      keymap = false,
    },
  },
}
