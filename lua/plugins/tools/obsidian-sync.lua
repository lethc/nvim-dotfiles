-- obsidian-sync.nvim (github.com/lethc/obsidian-sync.nvim):
--   * Obsidian (reading view, with images) follows the Neovim cursor.
--   * <leader>nt opens the TickTick menu for the current note: create a task, bind to an existing one,
--     complete, pull changes. Needs a token: the menu offers to set it.
--   * <leader>nf opens the Flashcards menu: generate flashcards from the note with the AI provider you choose,
--     review them and save the chosen ones in the note's "## Flashcards" section.
--   * :Relations and :Diagram show how the note relates to others.
-- Only acts on Markdown files inside a vault (a folder with .obsidian). Needs Node.js for TickTick, flashcards
-- and relations; the CLI ships bundled with the plugin.
-- Where it lives: lazy uses the local checkout in dev.path (see init.lua) when it exists, so edits there apply
-- on restart; otherwise it clones the repository into its own plugin folder (stdpath("data")/lazy).
-- Commands: :ObsidianSync status|on|off|now|autosave,  :TickTick [create|bind|complete|pull|open|token|status],
--           :Flashcards [generate|review|deck|provider|model|random|settings|key|endpoint|status], :Relations, :Diagram
return {
  "lethc/obsidian-sync.nvim",
  dev = true,
  main = "obsidian_sync",
  ft = "markdown",
  cmd = { "ObsidianSync", "TickTick", "Flashcards", "Relations", "Diagram" },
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
