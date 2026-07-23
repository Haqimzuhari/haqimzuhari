local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Font
config.font = wezterm.font("CaskaydiaCove Nerd Font")
config.font_size = 15.0

-- Background (flat, no gradient)
config.colors = {
  background = "#1a1d29",
  foreground = "#c0c5ce",
}

-- Tab bar
config.use_fancy_tab_bar = true

-- Window sizing
config.initial_cols = 160
config.initial_rows = 45
config.adjust_window_size_when_changing_font_size = false
config.default_cwd = wezterm.home_dir

-- Status bar (colored segments)
wezterm.on("update-status", function(window, pane)
  local date = wezterm.strftime("%a %b %-d %H:%M")
  local hostname = wezterm.hostname()
  local workspace = window:active_workspace()

  window:set_right_status(wezterm.format {
    { Foreground = { Color = "#89b4fa" } },
    { Text = " " .. workspace .. " " },
    { Foreground = { Color = "#cdd6f4" } },
    { Text = date .. "  " },
    { Foreground = { Color = "#a6adc8" } },
    { Text = hostname .. "  " },
  })
end)

-- Repo management
local repo_menu = require 'repo-menu'
config.launch_menu = repo_menu.launch_menu

config.keys = {
  repo_menu.launcher_key(),

  {
    key = "a",
    mods = "CTRL|OPT|SHIFT",
    action = wezterm.action.SplitPane { direction = "Right", size = { Percent = 50 } },
  },
  {
    key = "z",
    mods = "CTRL|OPT|SHIFT",
    action = wezterm.action.SplitPane { direction = "Down", size = { Percent = 50 } },
  },
  {
    key = "%",
    mods = "OPT|CTRL|SHIFT",
    action = wezterm.action.DisableDefaultAssignment,
  },
  {
    key = "\"",
    mods = "OPT|CTRL|SHIFT",
    action = wezterm.action.DisableDefaultAssignment,
  },
}

return config