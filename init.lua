print("Maia!" .. os.date("%H:%M:%S"))

-- define a numeração das linhas
vim.opt.number = true

-- converte TABs em espaços
vim.opt.expandtab = true

-- Define quantos espaços o caractere TAB representa visualmete 
-- Importante para ver corretamente arquivos que usam TABs raias (sem caracteres de espaço)
vim.opt.tabstop = 4

-- Define quantos espaços o TAB ou BACKSPACE insere/remove enquanto você tecla TAB.
vim.opt.softtabstop = 4

-- Define quantos espaços adicionar/remover na indentação automática, por exemplo ao usar -- >>, <<, etc.
vim.opt.shiftwidth = 4

require("config.lazy")
