return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function () 
        -- Ativar folding baseado no Tree-sitter
        vim.o.foldmethod = "expr"
        vim.o.foldexpr = "nvim_treesitter#foldexpr()"
        vim.o.foldenable = false  -- Não dobra automaticamente ao abrir arquivos

        local configs = require("nvim-treesitter.config")
        configs.setup({
            ensure_installed = { "c", "lua", "javascript", "html", "java", "python" },
            sync_install = false,
            highlight = { enable = true },
            indent = { enable = true },  
            textobjects = {
              select = {
                enable = true,
                lookahead = true,
                keymaps = {
                  ["af"] = "@function.outer",  -- selecionar a função toda
                  ["if"] = "@function.inner",  -- selecionar o corpo da função
                  ["ac"] = "@class.outer", -- selecionar toda classe
                  ["ic"] = "@class.inner", -- selecionar interior da classe
                  ["aa"] = "@parameter.outer", --  selecionar parâmetro inteiro
                  ["ia"] = "@parameter.inner", -- selecionar apenas o nome do parametro
                },
              },
            },
        })
    end
}
