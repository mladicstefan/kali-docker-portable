# ============================================================
# .zshrc — Kali HTB Container Shell Config
# ============================================================
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="agnoster"
plugins=(git z fzf colored-man-pages)
source $ZSH/oh-my-zsh.sh

if [ -z "$TMUX" ]; then
  tmux attach-session -t main 2>/dev/null || tmux new-session -s main
fi

# Python venv
export PATH="/opt/venv/bin:$PATH"

# ── HTB Aliases ──────────────────────────────────────────────
alias ll='ls -lahF --color=auto'
alias ports='nmap -sV -sC -oA nmap/initial'
alias portsall='nmap -sV -sC -p- --min-rate 5000 -oA nmap/full'
alias udp='nmap -sU --top-ports 20 -oA nmap/udp'
alias ferox='feroxbuster --url'
alias revshell='python3 -c "import pty;pty.spawn(\"/bin/bash\")"'

# ── Quick box setup: `box 10.10.11.x BoxName` ────────────────
box() {
  export IP="$1"
  export BOX="$2"
  mkdir -p "$BOX"/{nmap,web,exploits,loot}
  cd "$BOX"
  echo "[*] Target: $IP  Box: $BOX"
  echo "[*] Dirs: nmap/ web/ exploits/ loot/"
}

# ── Show tun0 IP quickly ──────────────────────────────────────
alias vpnip='ip -4 addr show tun0 2>/dev/null | grep -oP "(?<=inet )[\d.]+" || echo "tun0 not up"'

# ── Prompt extras ─────────────────────────────────────────────
PROMPT='%{%F{red}%}[HTB]%{%f%} '$PROMPT
