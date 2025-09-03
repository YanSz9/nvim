-- tree explorer
vim.keymap.set('n', '<leader>ee', '<cmd>NvimTreeToggle<CR>', { desc = 'Toggle file explorer' })
vim.keymap.set('n', '<leader>ef', '<cmd>NvimTreeFindFile<CR>', { desc = 'Toggle file explorer on current file' })
vim.keymap.set('n', '<leader>ec', '<cmd>NvimTreeCollapse<CR>', { desc = 'Collapse file explorer' })
vim.keymap.set('n', '<leader>er', '<cmd>NvimTreeRefresh<CR>', { desc = 'Refresh file explorer' })
vim.keymap.set('n', '<C-b>', '<cmd>NvimTreeToggle<CR>', { desc = 'Toggle file explorer with Ctrl+b' })

-- utilities
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move line down' })
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move line up' })
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Scroll down' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Scroll up' })
vim.keymap.set('n', 'J', 'mzJ`z', { desc = 'Join lines' })
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'Center next search result' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'Center previous search result' })
vim.keymap.set({ 'v' }, '<leader>D', [["_d]], { desc = 'Delete to black hole register' })
vim.keymap.set('n', '<C-f>', '<cmd>silent !tmux neww tmux-sessionizer<CR>')
vim.keymap.set('n', '<leader>rw', [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = 'Replace word under cursor' })

vim.keymap.set('n', '<leader>o', 'o<ESC>', { desc = 'Insert new line below' })
vim.keymap.set('n', '<leader>O', 'O<ESC>', { desc = 'Insert new line above' })

-- TypeScript / JavaScript execution
vim.keymap.set(
  'n',
  '<leader>rt',
  '<cmd>w | vsplit | terminal node --loader ts-node/esm %<CR>',
  { desc = 'Run TypeScript with ESM loader' }
)

vim.keymap.set(
  'n',
  '<leader>rtc',
  function()
    local file_dir = vim.fn.expand('%:p:h')
    local file_name = vim.fn.expand('%:t:r')
    
    vim.cmd('w')
    vim.cmd('vsplit')
    vim.cmd('terminal')
    
    vim.defer_fn(function()
      local job_id = vim.b.terminal_job_id
      if job_id then
        vim.fn.chansend(job_id, 'cd "' .. file_dir .. '"\n')
        vim.fn.chansend(job_id, 'npx tsc ' .. vim.fn.expand('%:t') .. ' --outDir ./dist --target es2020 --module commonjs\n')
        vim.fn.chansend(job_id, 'node ./dist/' .. file_name .. '.js\n')
      end
    end, 100)
  end,
  { desc = 'Compile and run TypeScript' }
)

vim.keymap.set(
  'n',
  '<leader>rtx',
  '<cmd>w | vsplit | terminal npx tsx %<CR>',
  { desc = 'Run with tsx (install: npm i -g tsx)' }
)

vim.keymap.set('n', '<leader>rj', '<cmd>split | terminal node %<CR>', { desc = 'Run JavaScript file in terminal' })
vim.keymap.set('n', '<leader>rd', '<cmd>split | terminal npm run dev<CR>', { desc = 'Run npm dev in terminal' })
vim.keymap.set('n', '<leader>rs', '<cmd>split | terminal npm start<CR>', { desc = 'Run npm start in terminal' })
vim.keymap.set('n', '<leader>rb', '<cmd>split | terminal npm run build<CR>', { desc = 'Run npm build in terminal' })

vim.keymap.set('n', '<leader>rg', '<cmd>split | terminal go run %<CR>', { desc = 'Run Go file in terminal' })
vim.keymap.set('n', '<leader>rgm', '<cmd>split | terminal go run main.go<CR>', { desc = 'Run Go main.go in terminal' })
vim.keymap.set('n', '<leader>rgb', '<cmd>split | terminal go build<CR>', { desc = 'Build Go project in terminal' })
vim.keymap.set('n', '<leader>rgt', '<cmd>split | terminal go test<CR>', { desc = 'Run Go tests in terminal' })

vim.keymap.set('n', '<space>tt', '<cmd>vsplit | terminal<CR>', { desc = 'Split vertical + terminal' })