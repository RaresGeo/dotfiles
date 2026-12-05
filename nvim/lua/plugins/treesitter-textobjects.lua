-- Jump to the start of the innermost function around the cursor. Pressing it
-- again from that start climbs to the enclosing function.
local function goto_function_start()
    local shared = require("nvim-treesitter-textobjects.shared")
    local row = vim.api.nvim_win_get_cursor(0)[1]

    local range = shared.textobject_at_point("@function.outer", "textobjects")
    local at_start = range and range[1] == row - 1 and vim.fn.col(".") == vim.fn.indent(row) + 1
    if at_start then
        -- Already at this function's start, so look from the end of the line above
        local above = row - 1
        range = above >= 1
            and shared.textobject_at_point("@function.outer", "textobjects", 0,
                { above, math.max(#vim.fn.getline(above) - 1, 0) })
            or nil
    end

    if not range then
        vim.notify("Couldn't find start of function", vim.log.levels.WARN)
        return
    end

    vim.cmd("normal! m'") -- add to the jumplist so <C-o> goes back
    vim.api.nvim_win_set_cursor(0, { range[1] + 1, 0 })
    vim.cmd("normal! ^")
end

return {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    keys = {
        { "<leader>fs", goto_function_start, desc = "Go to start of function" },
    },
}
