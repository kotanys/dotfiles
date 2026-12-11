set commentstring=--\ %s
set comments=:--,:---
set foldmethod=expr
set foldexpr=v:lua.vim.treesitter.foldexpr()
set nofoldenable

vim.api.nvim_create_user_command("VhdlAlign", function (p)
    local cmd = require('config.align').user_command
    p.name = "Align"
    p.nargs = "1"
    for _, s in ipairs({":", ":=", "<=", "=>"}) do
        p.args = s
        p.fargs = {s}
        cmd(p)
    end
end, { range = true })

vim.keymap.set("v", "<Leader>av", ":'<,'>VhdlAlign<cr>")
