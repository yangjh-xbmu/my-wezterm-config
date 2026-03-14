local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- ============================================
-- 分屏快捷键 - 与 Windows Terminal 一致
-- ============================================
config.keys = {
  -- Ctrl+Shift+| 垂直分屏（左右分割）
  {
    key = '|',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.SplitPane { direction = 'Right' },
  },
  -- Ctrl+Shift+- 水平分屏（上下分割）
  {
    key = '_',  -- 实际上是 Shift+- 产生的字符
    mods = 'CTRL|SHIFT',
    action = wezterm.action.SplitPane { direction = 'Down' },
  },
  -- 可选：添加更多实用的分屏相关快捷键
  -- Ctrl+Shift+w 关闭当前面板
  {
    key = 'w',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.CloseCurrentPane { confirm = true },
  },
  -- Alt+方向键 在面板之间切换
  {
    key = 'LeftArrow',
    mods = 'ALT',
    action = wezterm.action.ActivatePaneDirection 'Left',
  },
  {
    key = 'RightArrow',
    mods = 'ALT',
    action = wezterm.action.ActivatePaneDirection 'Right',
  },
  {
    key = 'UpArrow',
    mods = 'ALT',
    action = wezterm.action.ActivatePaneDirection 'Up',
  },
  {
    key = 'DownArrow',
    mods = 'ALT',
    action = wezterm.action.ActivatePaneDirection 'Down',
  },
}

return config
