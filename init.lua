require("config.lazy")
-- Load every config file AFTER lazy
local config_path = vim.fn.stdpath("config") .. "/lua/config"
for _, file in ipairs(vim.fn.readdir(config_path)) do
  if file ~= "lazy.lua" and file:sub(-4) == ".lua" then
    local module = "config." .. file:sub(1, -5)
    require(module)
  end
end

vim.opt.fillchars:remove("eob:")

-- List characters
vim.opt.wrap = false
vim.opt.list = true
vim.opt.listchars = {
  tab = "▸ ", -- tab characters
  trail = "·", -- trailing spaces
  nbsp = "␣", -- non-breaking spaces
  extends = "›", -- when lines continue right
  precedes = "‹", -- when lines continue left
}

vim.diagnostic.enable(false)
vim.lsp.inlay_hint.enable(false)

vim.wo.number = false
vim.wo.relativenumber = false
