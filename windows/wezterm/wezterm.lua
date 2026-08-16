

local Config = require('config')                   -- 这里是引用config/init.lua文件, 返回他定义的Config类型.


require('event.gui-startup')                       -- 打开时全屏 / 设置位置
require('event.new-tab-button').setup()            -- new tab 
require('event.rename_tab_title') 
require('event.title') 

-- require('event.right-status').setup({ date_format = '%a %H:%M:%S' })


return Config:init()
   :append(require('config.general'))
   :append(require('config.appearance'))           -- 外观
   :append(require('config.bindings'))             -- 键盘绑定
   :append(require('config.launch')).options















-- todo
-- require('config.left-status').setup()
-- require('config.right-status').setup({ date_format = '%a %H:%M:%S' })

--require('config.tab-title').setup({
--   hide_active_tab_unseen = true,
--   unseen_icon = 'numbered_box',
--   show_progress = true,
--})

