---@type Config
return {
   default_prog = { 'pwsh', '-NoLogo' },
   launch_menu = {
      { label = 'pwsh', args = { 'pwsh', '-NoLogo' } },
      { label = 'PowerShell', args = { 'powershell' } },
      { label = 'cmd', args = { 'cmd' } },
      { label = 'Nushell', args = { 'nu' } },
      --{ label = 'Msys2', args = { 'ucrt64.cmd' } },
      {label = 'Git Bash', args = { 'D:\\Dev\\Git\\bin\\bash.exe'} },
   },

   -- domains
   -- ref: https://wezfurlong.org/wezterm/config/lua/SshDomain.html
   ssh_domains = {
      {
         name = 'server',
         remote_address = '104.208.73.250',
         username = 'hgy',
         -- WezTerm: 默认值, 使用 WezTerm 的多路复用客户端, 但需要在服务器上安装 WezTerm
         -- None: 不使用任何多路复用, 连接是 SSH, 使用与 wezterm ssh 相同的机制; 连接中断将导致所有窗格/标签页丢失
         multiplexing = 'None',
         ssh_option = {
            identityfile = 'C:\\Users\\16043\\.ssh\\hgy-Server_key.pem',
            port ='22'
         },
      }
   },

   -- ref: https://wezfurlong.org/wezterm/config/lua/WslDomain.html
   wsl_domains = {
      {
         name = 'wsl:ubuntu-zsh',
         distribution = 'Ubuntu-22.04',
         username = 'hgy',
         -- default_cwd = '~/Code',
         -- default_prog = { 'zsh', '-l' },
      },
      {
         name = 'wsl:ubuntu-zsh-zly',
         distribution = 'Ubuntu-22.04',
         username = 'zly',
         -- default_cwd = '~/Code',
         -- default_prog = { 'zsh', '-l' },
      },
      {
         name = 'wsl:ubuntu-bash',
         distribution = 'Ubuntu-22.04',
         username = 'hgy',
         -- default_cwd = '~/Code',
         default_prog = { 'bash' },
      }
   },

   default_domain = 'wsl:ubuntu-zsh'
}