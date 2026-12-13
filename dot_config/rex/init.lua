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
