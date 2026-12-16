vim.o.commentstring = '-- %s'
vim.o.comments = ':--,:---'
vim.o.foldmethod = 'expr'
vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.o.foldenable = false

vim.keymap.set('v', '<leader>av', ":'<,'>VhdlAlign<cr>")

vim.api.nvim_create_user_command('VhdlAlign', function (p)
    local cmd = require('config.align').user_command
    p.name = "Align"
    p.nargs = "1"
    for _, s in ipairs({":", ":=", "<=", "=>"}) do
        p.args = s
        p.fargs = {s}
        cmd(p)
    end
end, { range = true })
