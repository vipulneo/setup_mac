local wezterm = require("wezterm")
local act = wezterm.action

local config = wezterm.config_builder()

-- Font: Meslo first, JetBrains Mono for any glyph Meslo lacks
config.font = wezterm.font_with_fallback({
    "MesloLGS Nerd Font Mono",
    "JetBrainsMono Nerd Font Mono",
})
config.font_size = 16
config.line_height = 1.1
-- Disable ligatures (=> != etc. render as typed)
config.harfbuzz_features = { "calt=0", "clig=0", "liga=0" }

-- Window
config.enable_tab_bar = false -- tmux handles tabs/panes
config.window_decorations = "RESIZE"
config.window_padding = { left = 12, right = 12, top = 10, bottom = 6 }
config.window_background_opacity = 0.92
config.macos_window_background_blur = 20
config.native_macos_fullscreen_mode = true
config.adjust_window_size_when_changing_font_size = false
config.window_close_confirmation = "NeverPrompt"

-- Rendering
config.front_end = "WebGpu"
config.max_fps = 120

-- Cursor
config.default_cursor_style = "BlinkingBar"
config.cursor_blink_rate = 500
config.cursor_blink_ease_in = "Constant"
config.cursor_blink_ease_out = "Constant"

-- Behaviour
config.scrollback_lines = 10000
config.audible_bell = "Disabled"
-- Left Option sends Alt (word jumps, zsh/tmux Alt bindings); right Option still types special chars
config.send_composed_key_when_left_alt_is_pressed = false
config.send_composed_key_when_right_alt_is_pressed = true

-- Coolnight colorscheme
-- Index order: black, red, green, yellow, blue, magenta, cyan, white
config.colors = {
    foreground = "#CBE0F0",
    background = "#011423",
    cursor_bg = "#47FF9C",
    cursor_border = "#47FF9C",
    cursor_fg = "#011423",
    selection_bg = "#033259",
    selection_fg = "#CBE0F0",
    ansi = { "#214969", "#E52E2E", "#44FFB1", "#FFE073", "#0FC5ED", "#A277FF", "#24EAF7", "#CBE0F0" },
    brights = { "#4B6D8C", "#FF5C5C", "#7DFFC8", "#FFEBA0", "#5CD8F5", "#C3A6FF", "#7AF3FA", "#FFFFFF" },
}

-- macOS-style editing keys
config.keys = {
    -- Cmd+Left/Right: start/end of line
    { key = "LeftArrow", mods = "CMD", action = act.SendString("\x01") },
    { key = "RightArrow", mods = "CMD", action = act.SendString("\x05") },
    -- Opt+Left/Right: word back/forward
    { key = "LeftArrow", mods = "OPT", action = act.SendString("\x1bb") },
    { key = "RightArrow", mods = "OPT", action = act.SendString("\x1bf") },
    -- Cmd+Backspace: delete to start of line
    { key = "Backspace", mods = "CMD", action = act.SendString("\x15") },
    -- Cmd+K: clear scrollback and screen
    { key = "k", mods = "CMD", action = act.ClearScrollback("ScrollbackAndViewport") },
}

return config
