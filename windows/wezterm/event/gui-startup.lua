local wezterm = require('wezterm')

-- 捕获 GUI 启动事件
wezterm.on("gui-startup", function(cmd)
  local screen = wezterm.gui.screens().active               -- 获取屏幕信息
  local ratio = 0.7
  local width, height = screen.width * ratio, screen.height * ratio

  local tab, pane, window = wezterm.mux.spawn_window {      -- 启动一个默认窗口并设置位置
    position = {
      x = (screen.width - width) / 2,
      y = (screen.height - height) / 2,
      origin = 'ActiveScreen' }
  }

  window:gui_window():set_inner_size(width, height)         -- 获取 GUI 窗口对象并设置尺寸
end)