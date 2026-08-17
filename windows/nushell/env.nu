# env.nu
#
# Installed by:
# version = "0.114.1"
#
# Previously, environment variables were typically configured in `env.nu`.
# In general, most configuration can and should be performed in `config.nu`
# or one of the autoload directories.
#
# This file is generated for backwards compatibility for now.
# It is loaded before config.nu and login.nu
#
# See https://www.nushell.sh/book/configuration.html
#
# Also see `help config env` for more options.
#
# You can remove these comments if you want or leave
# them for future reference.

$env.CONDA_NO_PROMPT = true                              # 禁用nushell的对conda提示符修改, 因为starship中已经有相关的提示符了
$env.STARSHIP_SHELL = "nu"
# starship init nu | save -f ~/.cache/starship/init.nu   # 用starship初始化nu的配置文件, 只需要执行一次
use ~/.cache/starship/init.nu                            # 加载starship在nu的配置文件