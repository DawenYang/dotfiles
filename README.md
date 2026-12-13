# dotfiles

Personal config files managed with [chezmoi](https://chezmoi.io).

- **Terminal:** [Rex](https://www.superlogical.com/rex) (macOS + Windows)
- **Shell:** PowerShell 7 (`pwsh`) on Windows, zsh on macOS
- **Prompt:** [starship](https://starship.rs) in both shells

## Structure

```
dot_config/
  rex/              → ~/.config/rex/
  zed/              → ~/.config/zed/
  Code/User/        → ~/.config/Code/User/
Documents/PowerShell/
  Microsoft.PowerShell_profile.ps1  → ~/Documents/PowerShell/... (Windows only)
dot_zshrc           → ~/.zshrc (macOS only)
dot_ideavimrc       → ~/.ideavimrc
.stylua.toml        → ~/.stylua.toml
run_once_windows_setup.ps1   (creates AppData junctions on Windows)
```

`.chezmoiignore` keeps the pwsh profile off macOS and `.zshrc` off Windows.

On **macOS/Linux**, chezmoi places files directly into `~/.config/`.  
On **Windows**, most apps read from `%APPDATA%\` — a one-time junction setup
redirects those paths to `~/.config/` so everything stays in sync.

### Windows junction map

| App | Windows reads from | Chezmoi writes to |
|-----|--------------------|-------------------|
| Zed | `%APPDATA%\Zed` | `~/.config/zed` |
| VSCode | `%APPDATA%\Code\User` | `~/.config/Code/User` |
| Rex | `%APPDATA%\rex` | `~/.config/rex` |

## First-time setup

### 1. Install chezmoi, starship and Rex

```powershell
# Windows
winget install twpayne.chezmoi Starship.Starship Microsoft.PowerShell

# macOS
brew install chezmoi starship
```

Rex: download from <https://www.superlogical.com/rex/download>. The Windows
client is in alpha (early access via Rex's Discord).

Rex's font, theme and shell are set in its Settings UI, not `init.lua`. On
Windows set **Settings → Terminal → Shell** to `pwsh`; on macOS leave it empty
to use the login shell (zsh).

### 2. Configure chezmoi source

```powershell
# Clone the repo
git clone git@github.com:DawenYang/dotfiles.git ~/dotfiles

# Point chezmoi at it (one-time, per machine)
# Windows — write chezmoi.toml manually (no [chezmoi] section wrapper):
echo 'sourceDir = "C:/Dev/dotfiles"' > ~/.config/chezmoi/chezmoi.toml

# macOS/Linux
echo 'sourceDir = "~/dotfiles"' > ~/.config/chezmoi/chezmoi.toml
```

> **Windows note:** `chezmoi init --source <path>` does NOT persist the source
> path. Write `chezmoi.toml` manually using flat TOML (no `[chezmoi]` section).

### 3. Apply

```powershell
chezmoi apply
```

This places all config files. On **Windows** it also runs
`run_once_windows_setup.ps1` once, which creates `%APPDATA%` junctions for Zed,
VSCode and Rex.

If an AppData directory already exists (app was previously installed), the
Windows script will warn instead of overwriting. In that case:

1. Close the app
2. Move its contents to the corresponding `~/.config/<app>` directory
3. Delete the original AppData directory
4. Re-run: `chezmoi apply`

## Daily sync

### Pull remote changes → local

```sh
chezmoi update
```

### Push local changes → remote

chezmoi manages two locations:

- **Source** — the repo (`dot_config/zed/settings.json`, etc.)
- **Target** — the actual config files placed at `~/.config/`

When you edit a config file directly in the repo (source), commit and push:

```sh
czpush "describe your change"
```

When an app (e.g. Zed) modifies its config via the GUI, it writes to the target.
The source (repo) won't know about it until you sync back:

```sh
czr                       # copies target → source (re-adds changed files)
czd                       # preview what changed
czpush "describe your change"
```

The `cz*` helpers are defined in both the pwsh profile and `.zshrc`.

> **How the sync path works on Windows:**
> ```
> repo (source)  →[chezmoi apply]→   ~/.config/zed/  ←[junction]←  %APPDATA%\Zed\
> repo (source)  ←[chezmoi re-add]←  ~/.config/zed/
> ```
> The junction makes `%APPDATA%\Zed` and `~/.config/zed/` the same directory.
> `chezmoi re-add` is still required to propagate GUI-driven changes back to the repo.

## Adding a new app

### Windows (needs junction)

Add an entry to `$Mappings` in `run_once_windows_setup.ps1`:

```powershell
@{
    Name   = "AppName"
    Source = "$env:APPDATA\AppName"               # where Windows looks
    Target = "$env:USERPROFILE\.config\appname"   # where chezmoi puts it
}
```

Then add the config files under `dot_config/appname/` in the repo.

### Any platform (no junction needed)

If the app natively respects `~/.config/<app>`, just add the config files under
`dot_config/<appname>/` — no script changes required.
