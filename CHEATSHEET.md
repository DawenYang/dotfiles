# Cheatsheet: Rex and Helix

"(custom)" marks bindings from this repo. Everything else is the default.
Rex keys are for macOS.

## Rex

### Tabs and sessions
| Keys | Action |
|---|---|
| `Cmd+T` | New tab |
| `Cmd+Option+W` | Close tab |
| `Cmd+1`…`9` | Go to tab |
| `Cmd+Shift+[` / `]` | Previous / next tab |
| `Cmd+N` | New session |
| `Cmd+K` | Change session |
| `Cmd+Shift+T` | Undo close |

### Panes
| Keys | Action |
|---|---|
| `Cmd+D` | Split right |
| `Cmd+Shift+D` | Split down |
| `Cmd+Option+Arrow` | Focus pane |
| `Cmd+]` / `[` | Next / previous pane |
| `Cmd+Option+Shift+Arrow` | Move pane |
| `Cmd+Shift+Enter` | Zoom pane |
| `Cmd+W` | Close pane |

### Find and navigate
| Keys | Action |
|---|---|
| `Cmd+Shift+P` | Command palette |
| `Cmd+P` | Go to anything |
| `Cmd+Shift+G` | Go to directory (also "find previous" while finding) |
| `Cmd+F` | Find |
| `Cmd+Up` / `Down` | Previous / next prompt |
| `Cmd+/` | Toggle sidebar |
| `Cmd+=` / `-` / `0` | Font bigger / smaller / reset |

### Helix and lazygit from Rex (custom)
| Keys | Action |
|---|---|
| `Cmd+Shift+E` | Helix in a split |
| `Ctrl+Cmd+E` | Helix in a new tab |
| `Cmd+Shift+L` | lazygit in a split |

After editing `init.lua`: `rex config check && rex config reload`.

## Helix

Select first, then act: `x d` deletes a line, `w d` deletes a word.

### Modes and files
| Keys | Action |
|---|---|
| `i` / `a` / `o` | Insert before / after / on a new line |
| `j k` or `Esc` | Back to normal mode (`jk` is custom) |
| `v` | Select mode |
| `:w` / `Ctrl+S` | Save (`Ctrl+S` custom) |
| `:q` / `:q!` / `:wq` | Quit / discard / save and quit |
| `Ctrl+O` | File picker (custom) |
| `Ctrl+B` or `Space e` | File explorer |
| `Space b` | Open buffers |

### Move
| Keys | Action |
|---|---|
| `h j k l` | Left, down, up, right |
| `w` / `b` / `e` | Next word / back / word end |
| `g h` / `g l` / `g s` | Line start / end / first non-blank |
| `g g` / `g e` | File start / end |
| `s` | Jump to a word (custom) |
| `Ctrl+D` / `Ctrl+U` | Half page down / up |
| `/`, `n`, `N` | Search, next, previous (`Ctrl+F` also searches, custom) |

### Select and edit
| Keys | Action |
|---|---|
| `x` | Select line |
| `d` / `c` | Delete / change |
| `y` / `p` | Yank (also to system clipboard, custom) / paste |
| `u` / `U` | Undo / redo (`Ctrl+Y` also undoes, custom) |
| `Ctrl+C` / `X` / `V` | Copy / cut / paste (custom) |
| `Ctrl+A` or `%` | Select all (`Ctrl+A` custom) |
| `>` / `<` | Indent / unindent |
| `Space c` | Toggle comment |
| `Space f` | Format file or selection (custom) |
| `v` / `V` in select mode | Grow / shrink selection (custom) |

### Surround and text objects
| Keys | Action |
|---|---|
| `S` in select mode | Add surround (custom) |
| `m r` / `m d` | Replace / delete surround |
| `m i` / `m a` | Select inside / around |
| `m m` | Matching bracket |

### Multiple cursors
| Keys | Action |
|---|---|
| `C` | Add cursor below |
| `Space x` | Select regex matches in selection (custom) |
| `,` | Keep only the main cursor |

### Code (needs a language server)
| Keys | Action |
|---|---|
| `g d` / `g y` / `g i` / `g r` | Definition / type / implementation / references |
| `Space k` | Hover docs |
| `Space r` | Rename |
| `Space a` | Code action |
| `Space s` / `Ctrl+T` | File symbols / workspace symbols (`Ctrl+T` custom) |
| `Space d` | Diagnostics |
| `] d` / `[ d` | Next / previous diagnostic |
| `Space /` | Search the project |

### Windows
| Keys | Action |
|---|---|
| `Ctrl+W v` / `s` | Split right / down |
| `Ctrl+W h j k l` | Move between splits |
| `Ctrl+W w` | Next split |
| `Ctrl+W q` | Close split |

These work in normal mode. In insert mode, `Ctrl+W` deletes a word.

### Diffs
| Keys | Action |
|---|---|
| `Space g` | Changed files |
| `] g` / `[ g` | Next / previous change |
| `:sh git diff` | Whole diff in a popup |
| `:sh git diff %{buffer_name}` | Diff of the current file |
| `:reset-diff-change` | Undo the change under the cursor |

## Git

Helix has no commit window. Use lazygit (`Cmd+Shift+L` in Rex).

| Keys (lazygit) | Action |
|---|---|
| `Space` | Stage / unstage file |
| `Enter` | View the file's diff |
| `c` | Commit message box |
| `P` / `p` | Push / pull |
| `q` | Quit |

`git commit -v` opens the message in Helix with the diff below; finish with `:wq`.

`Space ?` lists every command. `hx --tutor` runs the tutorial.
