-- Rex config: ~/.config/rex/init.lua
-- Only key bindings and actions live here. Font, theme, opacity, blur and padding
-- are set in the app (Settings); import coolnight.ghostty for the theme.
-- Apply changes with: rex config reload   (validate first with: rex config check)

-- Pane management, mirroring the tmux "|" and "-" split habit
rex.bind("cmd+d", "pane.split", { direction = "right" })
rex.bind("shift+cmd+d", "pane.split", { direction = "down" })
rex.bind("cmd+e", "pane.zoom")
