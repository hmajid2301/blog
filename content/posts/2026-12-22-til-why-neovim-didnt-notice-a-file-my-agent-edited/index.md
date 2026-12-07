---
title: TIL - Why Neovim Didn't Notice a File My Agent Edited
date: "2026-12-22"
draft: true
canonicalURL: https://haseebmajid.dev/posts/2026-12-22-til-why-neovim-didnt-notice-a-file-my-agent-edited
tags:
  - neovim
  - ai
series:
  - TIL
---

I had a file open in Neovim while my coding agent edited it in another pane. The agent said it was done, but I
was still looking at the old text. I wanted to see the changes without closing the buffer or losing any edits
I'd made myself.

The command I needed was:

```vim
:checktime
```

This tells Neovim to check whether any open files have changed on disk. With `autoread` on (the default), it
reloads buffers I haven't edited. If I've also made unsaved changes, it warns me instead of silently replacing
them. That's why I reach for `:checktime` rather than `:edit!`, which throws away my unsaved changes.

The bit I was missing: `autoread` tells Neovim **what to do after it notices a change**. It doesn't make Neovim
watch the file continuously. Neovim already checks when it regains focus, provided the terminal or GUI tells it
that focus changed. If that doesn't happen in your setup, `:checktime` still works.

If you also want a check when switching buffers *inside* Neovim, add this to your `init.lua`:

```lua
vim.api.nvim_create_autocmd('BufEnter', {
  command = 'checktime',
})
```

That's it! If I've stayed in the same buffer the whole time, I just run `:checktime` before reviewing the
agent's changes.
