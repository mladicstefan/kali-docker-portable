# kali-htb

Kali Linux Docker environment for HackTheBox.

## Start

```bash
docker compose run kali        # fresh shell
docker compose run msf         # metasploit (separate container)
```

To reattach to a running container:
```bash
docker compose start kali
docker exec -it kali-htb /bin/zsh
```

## HTB Commands

| Command | Description |
|---|---|
| `box 10.10.11.x BoxName` | Sets `$IP`, `$BOX`, creates `nmap/ web/ exploits/ loot/`, cds in |
| `vpnip` | Shows your tun0 IP (HTB VPN) |
| `ports` | nmap default scripts + version scan, saves to `nmap/initial` |
| `portsall` | Full port scan, saves to `nmap/full` |
| `udp` | Top 20 UDP ports, saves to `nmap/udp` |
| `ferox <url>` | feroxbuster directory brute-force |
| `revshell` | Spawns a PTY bash shell (for stabilizing reverse shells) |

## Shell Features

- **zsh-autocomplete** — tab completion menu as you type
- **zsh-autosuggestions** — ghost text from history, accept with `→`
- **zsh-syntax-highlighting** — red = bad command, green = valid
- **History** — 50k entries, persisted across restarts via Docker volume, shared across sessions

## Rebuild

Only needed when changing `Dockerfile`:
```bash
docker compose build --no-cache
```

`.zshrc` and `tmux.conf` changes apply immediately on next shell start — no rebuild needed.

## Metasploit

```bash
docker compose run msf
```
Loot is shared with the kali container at `./htb/`.
