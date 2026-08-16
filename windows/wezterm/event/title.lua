local wezterm = require 'wezterm'
local act = wezterm.action

wezterm.on('format-tab-title', function(tab, _tabs, _panes, _config, hover, max_width)
   -- if not tab_list[tab.tab_id] then
   --    tab_list[tab.tab_id] = Tab:new()
   -- end
   -- -- `max_width` refers to the `tab_max_width` option set in `config/appearance.lua`
   -- tab_list[tab.tab_id]:update_cells(valid_opts, tab, hover, max_width)
   -- return tab_list[tab.tab_id]:render()
end)


