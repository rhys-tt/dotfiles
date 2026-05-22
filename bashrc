# =======================================================================
# 自定义核心配置 (放在最底部，确保拥有最高优先级，不被系统覆盖)
# =======================================================================

# 1. 极简炫彩 Bash 提示符 (青色用户 @ 紫色主机 : 黄色路径)
PS1="\[\e[1;36m\]\u\[\e[0m\]@\[\e[1;35m\]\h\[\e[0m\]:\[\e[1;33m\]\w\[\e[0m\] \$ "

# 2. 你的专属常用 Alias
alias dc="cd"
alias ll="ls -alF"
alias py="python3"

# =======================================================================
# 基础系统环境配置 (保留自系统默认)
# =======================================================================

# 非交互式 Shell 直接返回
case $- in
    *i*) ;;
      *) return;;
esac

# 历史记录管理
HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=2000

# 自动检查窗口大小
shopt -s checkwinsize

# 开启色彩支持
export TERM="xterm-256color"
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# 开启自动补全
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi
