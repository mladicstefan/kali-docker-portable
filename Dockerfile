FROM kalilinux/kali-rolling AS base

ENV DEBIAN_FRONTEND=noninteractive \
    TERM=xterm-256color \
    LANG=C.UTF-8

RUN apt-get update && apt-get upgrade -y && apt-get install -y --no-install-recommends \
    curl wget git vim tmux zsh fzf bat fd-find ripgrep \
    nmap netcat-traditional dnsutils whois \
    gobuster ffuf nikto sqlmap wfuzz feroxbuster \
    impacket-scripts \
    john hashcat \
    seclists \
    python3 python3-pip python3-venv \
    file exiftool steghide \
    zsh-autosuggestions zsh-syntax-highlighting \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

RUN pip install --no-cache-dir \
    pwntools \
    requests \
    beautifulsoup4 \
    paramiko \
    impacket

RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

RUN mkdir -p /root/.oh-my-zsh/custom/plugins/zsh-autocomplete && \
    curl -fsSL https://github.com/marlonrichert/zsh-autocomplete/archive/refs/heads/main.tar.gz \
    | tar -xz --strip-components=1 -C /root/.oh-my-zsh/custom/plugins/zsh-autocomplete

COPY config/.zshrc /root/.zshrc
COPY config/tmux.conf /root/.tmux.conf

RUN mkdir -p /root/htb
WORKDIR /root/htb
VOLUME ["/root/htb"]

SHELL ["/bin/zsh", "-c"]
CMD ["tmux", "new-session", "-s", "main"]
