local wezterm = require 'wezterm'
local new_tab = require 'event.new-tab-button'
local act = wezterm.action

---@type Config
local config = {}


config.mouse_bindings = {
    -- 粘贴默认是鼠标中键, 这里添加了右键
	{
		event = { Down = { streak = 1, button = "Right" } },
		mods = "NONE",
		action = act({ PasteFrom = "Clipboard" }),
	},
}

config.keys = {
  -- 一个是关窗格, 一个是关tab
  -- 默认: shift+ctrl+w关tab; 关窗口没有快捷键; 
  {
    key = 'w',
    mods = 'CTRL|SHIFT',
    action = act.CloseCurrentTab { confirm = false }, -- 默认关tab会有弹窗提醒, confirm=false关掉
  },
  {
    key = 'q',
    mods = 'CTRL|SHIFT',
    action = act.CloseCurrentPane { confirm = false },
  },

  -- 将 ctrl+Backspace 替换为 ctrl+w, 用于删除单词. 
  -- 由于 ctrl+w 在 vim 也是删除单词, 这个配置可以直接在vim中也生效.
  {
    key = 'Backspace',
    mods = 'CTRL',
    action = act.SendKey {key = 'w', mods = 'CTRL'}, 
  },

  -- 给 tab title重命名
  {
    key = 'e', 
    mods = 'CTRL|SHIFT', 
    action = act{EmitEvent='rename-tab'},
  },

  -- 创建新的标签页. 默认的acation是 SpawnTab, 这里改为和右键new-tab-button一致, 会弹出一个selector
  -- 可以 ctrl + j/k 或者 输入前缀匹配 来选择launch选项
  {
    key = 't', 
    mods = 'CTRL|SHIFT', 
    action = wezterm.action_callback(
      function(win, pane)
        new_tab.open_launch_selector(win, pane)
      end) 
  },
}
return config