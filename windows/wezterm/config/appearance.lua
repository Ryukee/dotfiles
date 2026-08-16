local wezterm = require('wezterm')

---@type Config
return {
    
    --color_scheme = "Bamboo",

    --color_scheme = "Horizon Dark (base16)",
    --color_scheme = "Muse (terminal.sexy)",
    color_scheme = "Neutron",
    --color_scheme = "Pasque (base16)",
    --color_scheme = "Navy and Ivory (terminal.sexy)",
    --color_scheme = "JWR dark (terminal.sexy)",
    --color_scheme = "Kanagawa (Gogh)",
    --color_scheme = "SpaceGray Eighties Dull",
    --color_scheme = "Srcery (Gogh)",
    --color_scheme = "Wryan",
    --color_scheme = "Sequoia Moonlight",
    

    -- color_scheme = "Bitmute (terminal.sexy)",
    --color_scheme = "BlulocoDark",
    -- color_scheme = "Broadcast",
    --color_scheme = "Hacktober",
    -- color_scheme = "nord",
    --color_scheme = "One Dark (Gogh)",
    --color_scheme = "Material Darker (base16)",
    --color_scheme = "MaterialDark",
    --color_scheme = "MaterialDarker",
    --color_scheme = "darkmoss (base16)",
    --color_scheme = "Darktooth (base16)",
    -- color_scheme = "Framer (base16)",
    -- color_scheme = "Frontend Galaxy (Gogh)",
    -- color_scheme = "Catppuccin Mocha",


    -- cursor
   animation_fps = 60,
   cursor_blink_ease_in = 'EaseOut',
   cursor_blink_ease_out = 'EaseOut',
   default_cursor_style = 'BlinkingBlock',
   cursor_blink_rate = 500,

   -- color_scheme
    colors = {
         background = '#1c1c23', 
        ansi = {
			"#1f2126",
			"#C4746E",
			"#55a067",
			"#c09850",
			"#485698",
			"#A292A3",
			"#8EA4A2",
			"#C8C093",
        }, 
        brights = {
			"#A6A69C",
			"#d04045",
			"#87A987",
			"#EeC889",
			"#80aed9",
			"#938AA9",
			"#7AA89F",
			"#C5C9C5",
        },
    },
    --colors = require("colors.hgy").colors,


   font = wezterm.font({ family = 'JetBrainsMono Nerd Font', weight = 'Medium' }),
   font_size = 11,

   --ref: https://wezfurlong.org/wezterm/config/lua/config/freetype_pcf_long_family_names.html#why-doesnt-wezterm-use-the-distro-freetype-or-match-its-configuration
   freetype_load_target = 'Normal', ---@type 'Normal'|'Light'|'Mono'|'HorizontalLcd'
   freetype_render_target = 'Normal', ---@type 'Normal'|'Light'|'Mono'|'HorizontalLcd'


   window_decorations = 'RESIZE',                       -- 关闭窗口标题栏
   enable_scroll_bar = false,                           -- 关闭滚动条
   window_close_confirmation = 'NeverPrompt',           -- 关掉关闭弹窗

   -- tabs
   show_tab_index_in_tab_bar = false,
   switch_to_last_active_tab_when_closing_tab = true,
   
   -- use_fancy_tab_bar = false,
   -- tab_max_width = 25,                      -- 只在use_fancy_tab_bar = false时生效
   -- tab_bar_at_bottom = true,
   -- hide_tab_bar_if_only_one_tab = true,

   

   -- command palette CTRL+SHIFT+P
   command_palette_fg_color = '#b4befe',
   command_palette_bg_color = '#11111b',
   command_palette_font_size = 12,
   command_palette_rows = 25,



}
