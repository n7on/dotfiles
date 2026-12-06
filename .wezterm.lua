-- WezTerm config mirroring .tmux.conf (prefix C-f, vim-style panes)
local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

if wezterm.target_triple:find('windows') then
  config.default_prog = { 'pwsh.exe', '-NoLogo' }
end

-- ── General ──────────────────────────────────────────────────────────────────
config.scrollback_lines = 50000
config.window_close_confirmation = 'NeverPrompt'
config.audible_bell = 'Disabled'

-- ── Sessions (tmux-like) ─────────────────────────────────────────────────────
-- Panes live in a background wezterm-mux-server; the window just attaches.
-- Closing the window or `prefix d` detaches; reopening WezTerm reattaches.
config.unix_domains = { { name = 'unix' } }
config.default_gui_startup_args = { 'connect', 'unix' }

-- ── Prefix ───────────────────────────────────────────────────────────────────
config.leader = { key = 'f', mods = 'CTRL', timeout_milliseconds = 1000 }

-- ── Appearance — minimal ─────────────────────────────────────────────────────
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = true
config.show_new_tab_button_in_tab_bar = false
config.inactive_pane_hsb = { saturation = 1.0, brightness = 0.8 }
config.colors = {
  tab_bar = {
    background = 'none',
    active_tab = { bg_color = 'none', fg_color = '#ffffff', intensity = 'Bold' },
    inactive_tab = { bg_color = 'none', fg_color = '#585858' },
  },
}

-- " 1:title " like tmux window-status-format
wezterm.on('format-tab-title', function(tab)
  local title = tab.tab_title
  if not title or #title == 0 then title = tab.active_pane.title end
  return ' ' .. (tab.tab_index + 1) .. ':' .. title .. ' '
end)

-- status-right: just the hostname
wezterm.on('update-status', function(window)
  window:set_right_status(' ' .. wezterm.hostname() .. ' ')
end)

-- ── Keys ─────────────────────────────────────────────────────────────────────
config.keys = {
  -- C-f C-f sends a literal C-f
  { key = 'f', mods = 'LEADER|CTRL', action = act.SendKey { key = 'f', mods = 'CTRL' } },

  -- General
  { key = 'Space', mods = 'LEADER', action = act.ActivateCopyMode },
  { key = 'r', mods = 'LEADER', action = act.ReloadConfiguration },
  { key = 'd', mods = 'LEADER', action = act.DetachDomain { DomainName = 'unix' } },
  { key = ',', mods = 'LEADER', action = act.PromptInputLine {
      description = 'Tab name:',
      action = wezterm.action_callback(function(window, _, line)
        if line then window:active_tab():set_title(line) end
      end),
  } },

  -- Pane navigation (vim-style)
  { key = 'h', mods = 'LEADER', action = act.ActivatePaneDirection 'Left' },
  { key = 'j', mods = 'LEADER', action = act.ActivatePaneDirection 'Down' },
  { key = 'k', mods = 'LEADER', action = act.ActivatePaneDirection 'Up' },
  { key = 'l', mods = 'LEADER', action = act.ActivatePaneDirection 'Right' },

  -- Resize panes with H/J/K/L (repeatable via key table below)
  { key = 'H', mods = 'LEADER|SHIFT', action = act.Multiple { act.AdjustPaneSize { 'Left', 5 }, act.ActivateKeyTable { name = 'resize', one_shot = false, timeout_milliseconds = 600 } } },
  { key = 'J', mods = 'LEADER|SHIFT', action = act.Multiple { act.AdjustPaneSize { 'Down', 5 }, act.ActivateKeyTable { name = 'resize', one_shot = false, timeout_milliseconds = 600 } } },
  { key = 'K', mods = 'LEADER|SHIFT', action = act.Multiple { act.AdjustPaneSize { 'Up', 5 }, act.ActivateKeyTable { name = 'resize', one_shot = false, timeout_milliseconds = 600 } } },
  { key = 'L', mods = 'LEADER|SHIFT', action = act.Multiple { act.AdjustPaneSize { 'Right', 5 }, act.ActivateKeyTable { name = 'resize', one_shot = false, timeout_milliseconds = 600 } } },

  -- Splits: | vertical, - horizontal (open in current dir)
  { key = '|', mods = 'LEADER|SHIFT', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = '-', mods = 'LEADER', action = act.SplitVertical { domain = 'CurrentPaneDomain' } },

  -- Windows (tabs)
  { key = 'c', mods = 'LEADER', action = act.SpawnTab 'CurrentPaneDomain' },
  { key = 'n', mods = 'LEADER', action = act.ActivateTabRelative(1) },
  { key = 'p', mods = 'LEADER', action = act.ActivateTabRelative(-1) },

  -- tmux defaults worth keeping
  { key = 'x', mods = 'LEADER', action = act.CloseCurrentPane { confirm = true } },
  { key = 'z', mods = 'LEADER', action = act.TogglePaneZoomState },
}

-- Prefix 1..9 jumps to tab (base-index 1)
for i = 1, 9 do
  table.insert(config.keys, { key = tostring(i), mods = 'LEADER', action = act.ActivateTab(i - 1) })
end

config.key_tables = {
  resize = {
    { key = 'H', mods = 'SHIFT', action = act.AdjustPaneSize { 'Left', 5 } },
    { key = 'J', mods = 'SHIFT', action = act.AdjustPaneSize { 'Down', 5 } },
    { key = 'K', mods = 'SHIFT', action = act.AdjustPaneSize { 'Up', 5 } },
    { key = 'L', mods = 'SHIFT', action = act.AdjustPaneSize { 'Right', 5 } },
    { key = 'Escape', action = 'PopKeyTable' },
  },
}

return config
