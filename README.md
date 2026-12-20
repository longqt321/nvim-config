Run these lines below to install nvim config
```
ln -s ~/Projects/nvim-config ~/.config/nvim
```

Then open `nvim` and run:
- `:Lazy sync` to install plugins
- `:MasonToolsInstall` to install LSP servers and formatters

Keymaps:
- `<C-f>`: file tree
- `<leader>ff`: find files, `<leader>fg`: live grep, `<leader>fb`: buffers
- `<leader>fs`: scripts & tasks (Enter opens, Ctrl-e runs in floating terminal)
- `<leader>cf`: format buffer
