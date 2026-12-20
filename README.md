Run these lines below to install nvim config
```
ln -s ~/Projects/nvim-config ~/.config/nvim
```

Then open `nvim` and run:
- `:Lazy sync` to install plugins
- `:MasonToolsInstall` to install LSP servers and formatters

Reading files:
- `<C-f>`: file tree
- `<leader>ff`: find files, `<leader>fF`: find files in home, `<leader>fm`: find markdown & notebooks (Documents, Downloads, Projects)
- `<leader>fg`: live grep, `<leader>fb`: buffers, `<leader>fo`: recent files
- `<leader>fs`: scripts & tasks (Enter opens, Ctrl-e runs in floating terminal)
- `<leader>mr`: toggle markdown render (Markdown and ipynb cells render inline, wrap enabled)
- `<leader>cf`: format buffer
