-- Rex terminal config (https://www.superlogical.com/rex/docs/customize/config.md)
--
-- Location: ~/.config/rex/init.lua (macOS/Linux), %AppData%\rex\init.lua (Windows,
-- via junction to ~/.config/rex). Rex does not watch this file:
--   rex config check    -- validate
--   rex config reload   -- apply
--
-- Font, theme and shell are GUI settings today (Settings > Terminal / Themes),
-- not init.lua keys. Leave Shell empty to use the login shell (zsh on macOS);
-- on Windows set it to pwsh.

-- Split panes
rex.bind("cmd+d", "pane.split", { direction = "right" })

-- Helix: open hx in the focused pane's folder
local terminal = "com.superlogical.terminal"

-- Prefer ~/.local/bin/hx (ready-built install), else hx from PATH.
local hx = "hx"
local home = os.getenv("HOME")
if home then
  local f = io.open(home .. "/.local/bin/hx", "r")
  if f then
    f:close()
    hx = home .. "/.local/bin/hx"
  end
end

local function helix_block(ctx)
  local p = rex.block.call(terminal, "process", { block_id = ctx.block_id })
  local cwd = p and p.foreground and p.foreground.cwd
  return rex.layout.block{
    flavor  = terminal .. ".shell",
    options = { command = { hx, "." }, cwd = cwd },
  }
end

rex.action{
  name  = "helix_split",
  title = "Open Helix in Split",
  run   = function(ctx)
    local r, err = rex.session.new_split{
      anchor_id = ctx.block_id, direction = "horizontal",
      side = "after", focus = true, layout = helix_block(ctx),
    }
    if err then error(err, 0) end
    return r
  end,
}

rex.action{
  name  = "helix_tab",
  title = "Open Helix in New Tab",
  run   = function(ctx)
    local r, err = rex.session.new_window{ focus = true, layout = helix_block(ctx) }
    if err then error(err, 0) end
    return r
  end,
}

rex.bind("shift+cmd+e", "helix_split")
rex.bind("ctrl+cmd+e", "helix_tab")

-- lazygit: open in a split, in the focused pane's folder
rex.action{
  name  = "lazygit_split",
  title = "Open lazygit in Split",
  run   = function(ctx)
    local p = rex.block.call(terminal, "process", { block_id = ctx.block_id })
    local cwd = p and p.foreground and p.foreground.cwd
    local r, err = rex.session.new_split{
      anchor_id = ctx.block_id, direction = "horizontal",
      side = "after", focus = true,
      layout = rex.layout.block{
        flavor  = terminal .. ".shell",
        options = { command = { "lazygit" }, cwd = cwd },
      },
    }
    if err then error(err, 0) end
    return r
  end,
}

rex.bind("shift+cmd+l", "lazygit_split")
