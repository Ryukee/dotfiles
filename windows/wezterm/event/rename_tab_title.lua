local wezterm = require 'wezterm'
local act = wezterm.action

wezterm.on('rename-tab', function(window, pane)
  window:perform_action(
    act.PromptInputLine {
      description = 'Enter new tab name',
      action = wezterm.action_callback(function(window, pane, line)
        if line then
          window:active_tab():set_title(line)
        end
      end),
    },
    pane
  )
end)


local times = 0
-- BUILTIN EVENT
-- wezterm.on('format-tab-title', function(tab, _tabs, _panes, _config, hover, max_width)
--   times = times + 1
--   return string.format("hhhh %d", times) 
-- end)
