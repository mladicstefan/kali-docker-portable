export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="agnoster"

plugins=(git z fzf colored-man-pages zsh-autosuggestions zsh-syntax-highlighting zsh-autocomplete)

source $ZSH/oh-my-zsh.sh

export PATH="/opt/venv/bin:$PATH"

HISTFILE=/root/.zsh_history_dir/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS HIST_FIND_NO_DUPS HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY SHARE_HISTORY EXTENDED_HISTORY

source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#666666"
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

alias ll='ls -lahF --color=auto'
alias ports='nmap -sV -sC -oA nmap/initial'
alias portsall='nmap -sV -sC -p- --min-rate 5000 -oA nmap/full'
alias udp='nmap -sU --top-ports 20 -oA nmap/udp'
alias ferox='feroxbuster --url'
alias revshell='python3 -c "import pty;pty.spawn(\"/bin/bash\")"'
alias vpnip='ip -4 addr show tun0 2>/dev/null | grep -oP "(?<=inet )[\d.]+" || echo "tun0 not up"'

box() {
  export IP="$1"
  export BOX="$2"
  mkdir -p "$BOX"/{nmap,web,exploits,loot}
  cd "$BOX"
  echo "[*] Target: $IP  Box: $BOX"
  echo "[*] Dirs: nmap/ web/ exploits/ loot/"
}

PROMPT='%{%F{red}%}[HTB]%{%f%} '$PROMPT
