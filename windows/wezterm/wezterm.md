WezTerm 的 Rust 底层在启动 Lua 引擎时会把 wezterm 这个模块注册为预加载模块(到Lua 的 package.loaded 表中)
