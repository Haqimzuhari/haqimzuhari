local wezterm = require 'wezterm'
local act = wezterm.action

local M = {}

local LAZYGIT_PATH = "/opt/homebrew/bin/lazygit"
local REPOS_FILE = wezterm.config_dir .. "/repo.json"

local function load_repos()
  local f = io.open(REPOS_FILE, "r")
  if not f then return {} end
  local content = f:read("*a")
  f:close()
  local ok, data = pcall(wezterm.json_parse, content)
  if ok then return data else return {} end
end

M.repos = load_repos()

-- Single trigger entry in the Shell menu; simulates Cmd+Shift+P
M.launch_menu = {
  {
    label = "Open Repo Here [⌘⇧R] ",
    args = {
      "osascript", "-e",
      'tell application "System Events" to keystroke "R" using {command down, shift down}',
    },
  },
}

-- Cmd+Shift+P: fuzzy picker, opens chosen repo into the currently active pane
function M.launcher_key()
  return {
    key = "r",
    mods = "CMD|SHIFT",
    action = wezterm.action_callback(function(window, pane)
      local choices = {}
      for _, repo in ipairs(M.repos) do
        table.insert(choices, { id = repo.cwd, label = repo.label })
      end
      window:perform_action(
        act.InputSelector {
          title = "Open repo here",
          choices = choices,
          fuzzy = true,
          action = wezterm.action_callback(function(win, p, id, label)
            if not id then return end
            p:send_text(string.format("cd %q && lazygit\n", id))
          end),
        },
        pane
      )
    end),
  }
end

return M