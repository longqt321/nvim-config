Run these lines below to install nvim config
```
ln -s ~/Projects/nvim-config ~/.config/nvim
```

Then open `nvim` and run:
- `:Lazy sync` to install plugins
- `:MasonToolsInstall` to install LSP servers and formatters
- `uv tool install pylatexenc` (for LaTeX math rendering in Markdown)

Reading files:
- `<C-b>`: toggle file tree, `<C-p>`: quick open file, `<C-f>`: search in current file
- `<leader>ff`: find files, `<leader>fF`: find files in home, `<leader>fm`: find markdown & notebooks (Documents, Downloads, Projects)
- `<leader>fG`: search text in documents (Documents, Downloads, Projects)
- `<leader>fg`: live grep in cwd, `<leader>fb`: buffers, `<leader>fo`: recent files
- `<leader>fs`: scripts & tasks (Enter opens, Ctrl-e runs in floating terminal)
- `<leader>oh`: document outline (headings for Markdown, cell picker for ipynb)
- `<leader>ml`: open link under cursor (Markdown links, wikilinks, bare URLs)
- `<leader>mi`: find and view image (Kitty graphics via snacks.nvim)
- `<leader>mr`: toggle markdown render (Markdown and ipynb cells render inline, wrap enabled; math via latex2text)
- `<leader>mv`: live browser preview for Markdown (pandoc + MathJax) and ipynb (nbconvert HTML); auto-reloads on save
- `<leader>uw`: toggle wrap, `<leader>rr`: reload file from disk

Quick actions:
- `<Tab>` / `<S-Tab>`: next / previous buffer
- `<C-w>`: close buffer, `<C-s>`: save, `<leader>bo`: close other buffers
- `<C-a>`: select all, `<C-c>` (visual): copy selection, `<C-v>` (insert): paste clipboard, `<C-v>` (visual): paste over selection
- `<leader>yp`: copy file path, `<leader>yn`: copy file name, `<leader>yf`: copy whole file
- `<Esc>`: clear search highlight, `<leader>cf`: format buffer
