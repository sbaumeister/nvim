-- Shortcuts for managing plugins with the built-in `vim.pack`.
-- See `:help vim.pack`.

local function update() vim.pack.update() end

local function status() vim.pack.update(nil, { offline = true }) end

-- Plugins removed from the config stay on disk until deleted explicitly.
local function clean()
  local unused = vim
    .iter(vim.pack.get())
    :filter(function(p) return not p.active end)
    :map(function(p) return p.spec.name end)
    :totable()

  if #unused == 0 then
    vim.notify('No unused plugins to remove.', vim.log.levels.INFO)
    return
  end

  local choice = vim.fn.confirm('Remove unused plugins?\n\n' .. table.concat(unused, '\n'), '&Yes\n&No', 2)
  if choice == 1 then vim.pack.del(unused) end
end

vim.api.nvim_create_user_command('PackUpdate', update, { desc = 'Update plugins' })
vim.api.nvim_create_user_command('PackStatus', status, { desc = 'Show plugin state and pending updates' })
vim.api.nvim_create_user_command('PackClean', clean, { desc = 'Remove plugins no longer in config' })

vim.keymap.set('n', '<leader>pu', update, { desc = '[P]lugins [U]pdate' })
vim.keymap.set('n', '<leader>ps', status, { desc = '[P]lugins [S]tatus' })
vim.keymap.set('n', '<leader>pc', clean, { desc = '[P]lugins [C]lean' })
