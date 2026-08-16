-- local platform = require('utils.platform')

---@type Config
return {
   -- ref: https://wezfurlong.org/wezterm/config/lua/SshDomain.html
   ssh_domains = {},

   -- ref: https://wezfurlong.org/wezterm/multiplexing.html#unix-domains
   unix_domains = {},

   -- ref: https://wezfurlong.org/wezterm/config/lua/WslDomain.html
   wsl_domains = {
      {
         name = 'wsl:ubuntu-zsh',
         distribution = 'Ubuntu-22.04',
         username = 'hgy',
         -- default_cwd = '~/Code',
         -- default_prog = { 'zsh', '-l' },
      }
   },

   default_domain = 'wsl:ubuntu-zsh'
}
