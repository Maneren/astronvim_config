---@param marker string
---@param start_line integer 1-based
---@param start_col integer 0-based byte index
---@param end_line integer 1-based
---@param end_col integer 0-based byte index of the last character
local function wrap_range(marker, start_line, start_col, end_line, end_col)
  local text = vim.api.nvim_buf_get_lines(0, end_line - 1, end_line, false)[1]
  local end_char = vim.fn.strcharpart(text:sub(end_col + 1), 0, 1)
  if end_char == "" then
    return
  end
  local insert_end = end_col + #end_char
  vim.api.nvim_buf_set_text(0, end_line - 1, insert_end, end_line - 1, insert_end, { marker })
  vim.api.nvim_buf_set_text(0, start_line - 1, start_col, start_line - 1, start_col, { marker })
end

---@param marker string
---@return fun()
local function wrap_visual(marker)
  return function()
    local region = vim.fn.getregionpos(vim.fn.getpos("v"), vim.fn.getpos("."), { type = vim.fn.mode() })
    local _, start_line, start_col = unpack(region[1][1])
    local _, end_line, end_col = unpack(region[#region][2])
    vim.cmd.normal { args = { "\27" }, bang = true }
    wrap_range(marker, start_line, start_col - 1, end_line, end_col - 1)
  end
end

_G.markdown_wrap_operator = function()
  local start_line, start_col = unpack(vim.api.nvim_buf_get_mark(0, "["))
  local end_line, end_col = unpack(vim.api.nvim_buf_get_mark(0, "]"))
  wrap_range(vim.b.markdown_wrap_marker, start_line, start_col, end_line, end_col)
end

---@param marker string
---@return fun(): string
local function wrap_operator(marker)
  return function()
    vim.b.markdown_wrap_marker = marker
    vim.go.operatorfunc = "v:lua.markdown_wrap_operator"
    return "g@"
  end
end

vim.keymap.set("n", "<LocalLeader>b", wrap_operator("**"), { buffer = true, expr = true, desc = "Markdown bold" })
vim.keymap.set("n", "<LocalLeader>i", wrap_operator("*"), { buffer = true, expr = true, desc = "Markdown italic" })
vim.keymap.set("n", "<LocalLeader>c", wrap_operator("`"), { buffer = true, expr = true, desc = "Markdown inline code" })

vim.keymap.set("x", "<LocalLeader>b", wrap_visual("**"), { buffer = true, desc = "Markdown bold" })
vim.keymap.set("x", "<LocalLeader>i", wrap_visual("*"), { buffer = true, desc = "Markdown italic" })
vim.keymap.set("x", "<LocalLeader>c", wrap_visual("`"), { buffer = true, desc = "Markdown inline code" })
