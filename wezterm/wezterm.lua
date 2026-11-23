local wezterm = require("wezterm")
local act = wezterm.action
local config = wezterm.config_builder()

config.default_domain = "WSL:Ubuntu-22.04"
config.default_prog = { "powershell.exe", "-NoLogo" }
config.color_scheme = "Builtin Solarized Light"
config.window_background_opacity = 0.8
config.window_decorations = "RESIZE"
config.hide_tab_bar_if_only_one_tab = false

wezterm.on("augment-command-palette", function()
  return {
    {
      brief = "Open PowerShell in new tab",
      action = act.SpawnCommandInNewTab({
        args = { "powershell.exe", "-NoLogo" },
        domain = { DomainName = "local" },
      }),
    },
  }
end)

config.leader = {
  key = "a",
  mods = "CTRL",
  timeout_milliseconds = 1000,
}

config.keys = {
  -- pane navigation
  {
    key = "h",
    mods = "LEADER",
    action = act.ActivatePaneDirection("Left"),
  },
  {
    key = "j",
    mods = "LEADER",
    action = act.ActivatePaneDirection("Down"),
  },
  {
    key = "k",
    mods = "LEADER",
    action = act.ActivatePaneDirection("Up"),
  },
  {
    key = "l",
    mods = "LEADER",
    action = act.ActivatePaneDirection("Right"),
  },

  -- pane splitting
  {
    key = "v",
    mods = "LEADER",
    action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
  },
  {
    key = "s",
    mods = "LEADER",
    action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
  },

  -- copy mode
  {
    key = "[",
    mods = "LEADER",
    action = act.ActivateCopyMode,
  },
  {
    key = "p",
    mods = "LEADER",
    action = act.PasteFrom("Clipboard"),
  }
}

return config
