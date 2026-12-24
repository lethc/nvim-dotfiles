-- Keymaps for Neovim's builtin multiple cursors (0.13+, see :help multicursor). They keep the keys
-- of multiple-cursors.nvim, which this replaces.
-- Normal-mode Q stays mapped to "close buffer" (config/keymaps.lua): these mappings are not
-- recursive, so the Q in them is the builtin one.
-- Clear the cursors with <Esc> in Normal mode (or the builtin <C-l>), bring them back with gQ.
local map = vim.keymap.set

-- Expression mapping: makes the selected text (Visual mode) or the word under the cursor the search
-- pattern and returns `keys`, so n / N keep walking the same matches.
local function on_matches(keys)
    return function()
        local mode = vim.fn.mode()
        local pattern, prefix = nil, ""
        if mode:find("^[vV\22]") then
            local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = mode })
            pattern = table.concat(
                vim.tbl_map(function(line)
                    return vim.fn.escape(line, [[\/]])
                end, lines),
                [[\n]]
            )
            prefix = "<Esc>`<" -- leave Visual mode at the start of the selection
        else
            local word = vim.fn.expand("<cword>")
            if word == "" then
                return ""
            end
            pattern = [[\<]] .. vim.fn.escape(word, [[\/]]) .. [[\>]]
        end
        vim.fn.setreg("/", [[\V]] .. pattern)
        vim.v.searchforward = 1
        return prefix .. keys
    end
end

local function add_and_move(motion)
    return function()
        for _ = 1, vim.v.count1 do
            vim.cmd("normal! 1Q" .. motion)
        end
    end
end

map("n", "<leader>j", add_and_move("j"), { desc = "Add cursor and move down" })
map("n", "<leader>k", add_and_move("k"), { desc = "Add cursor and move up" })
map("x", "<leader>m", "Q", { desc = "Add a cursor on each selected line" })
map("n", "<C-RightMouse>", "<C-LeftMouse>", { desc = "Add or remove cursor" })

map({ "n", "x" }, "<C-n>", on_matches("1Qn"), { expr = true, desc = "Add cursor and jump to next match" })
map({ "n", "x" }, "<leader><leader>n", on_matches("n"), { expr = true, desc = "Jump to next match, no cursor" })

-- Every match ends up selected: follow with c, d, I, A...
map({ "n", "x" }, "<leader>a", on_matches("zqngv"), { expr = true, desc = "Select all matches with cursors" })
map("n", "<leader>A", on_matches("gvzqngv"), { expr = true, desc = "Select matches inside the last selection" })

map("n", "<leader>l", "q=", { desc = "Toggle: other cursors follow motions" })

map("n", "<Esc>", function()
    vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
    vim.cmd("normal! \27")
end, { desc = "Clear multiple cursors" })
