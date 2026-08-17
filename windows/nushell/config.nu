# config.nu
#
# Installed by:
# version = "0.114.1"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R

$env.config = {
  shell_integration: {
    # 解决在wezterm中每按一个键就滚动一次缓冲区的bug  https://github.com/wezterm/wezterm/discussions/5859
    osc133: false 
  }
}

# 解决conda在nushell中不支持的问题  https://github.com/nushell/nu_scripts/tree/main/modules/virtual_environments
use ~/.config/nushell/virtual_environments/conda.nu