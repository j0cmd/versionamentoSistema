return {
  "catppuccin/nvim", 
  lazy = false, 
  priority = 1000, 
  name = "catppuccin",
  config = function()
    -- nome do tema: catppuccin-latte, catppuccin-frappe, catppuccin-macchiato,     catppuccin-mocha
    vim.cmd.colorscheme "catppuccin-mocha" 
  end,
}
