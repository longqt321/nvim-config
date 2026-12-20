Run these lines below to install nvim config
```
ln -s ~/Projects/nvim-config ~/.config/nvim
```

Then open `nvim` and run:
- `:Lazy sync` to install plugins
- `:MasonToolsInstall` to install LSP servers and formatters
- `uv tool install pylatexenc` (for LaTeX math rendering in Markdown)

Reading files:
- `<C-f>`: file tree
- `<leader>ff`: find files, `<leader>fF`: find files in home, `<leader>fm`: find markdown & notebooks (Documents, Downloads, Projects)
- `<leader>fg`: live grep, `<leader>fb`: buffers, `<leader>fo`: recent files
- `<leader>fs`: scripts & tasks (Enter opens, Ctrl-e runs in floating terminal)
- `<leader>mr`: toggle markdown render (Markdown and ipynb cells render inline, wrap enabled; math via latex2text)
- `<leader>uw`: toggle wrap, `<leader>rr`: reload file from disk

Quick actions:
- `<Tab>` / `<S-Tab>`: next / previous buffer
- `<C-w>`: close buffer, `<C-s>`: save
- `<C-a>`: select all, `<C-c>` (visual): copy selection, `<C-v>` (insert): paste clipboard
- `<leader>yp`: copy file path, `<leader>yn`: copy file name, `<leader>yf`: copy whole file
- `<leader>cf`: format buffer
