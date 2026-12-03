# ---------- history ----------
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS INTERACTIVE_COMMENTS

# ---------- completion ----------
autoload -Uz compinit && compinit -d ~/.cache/zcompdump
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# ---------- keybindings ----------
bindkey -e
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^[[3~' delete-char

# ---------- tools ----------
command -v fzf    >/dev/null && source <(fzf --zsh)
command -v zoxide >/dev/null && eval "$(zoxide init zsh --cmd cd)"
command -v direnv >/dev/null && eval "$(direnv hook zsh)"
export FZF_DEFAULT_OPTS="--height 45% --layout=reverse --border --info=inline"
command -v fd >/dev/null && export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export BAT_THEME="ansi"
export EDITOR="nvim"; export VISUAL="nvim"

# ---------- aliases ----------
if command -v eza >/dev/null; then
  alias ls='eza --icons --group-directories-first'
  alias ll='eza -lah --icons --git --group-directories-first'
  alias lt='eza --tree --level=2 --icons'
fi
command -v bat >/dev/null && alias cat='bat --paging=never'
alias grep='grep --color=auto'
alias ..='cd ..'; alias ...='cd ../..'
alias please='sudo $(fc -ln -1)'
alias ports='ss -tulpn'
alias myip='curl -s https://ifconfig.me; echo'
alias weather='curl -s wttr.in/?0'

# git
alias g='git'; alias gs='git status -sb'; alias ga='git add'; alias gaa='git add -A'
alias gc='git commit'; alias gcm='git commit -m'; alias gp='git push'; alias gl='git pull --rebase'
alias gd='git diff'; alias gco='git checkout'; alias gsw='git switch'
alias glg="git log --graph --pretty=format:'%C(yellow)%h%Creset %C(green)(%cr)%Creset %s %C(blue)<%an>%Creset%C(auto)%d' -20"

# containers (podman is native on Fedora)
command -v docker >/dev/null || alias docker='podman'
alias d='docker'; alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dc='docker compose'

# kubernetes / terraform (only active if installed)
if command -v kubectl >/dev/null; then
  alias k='kubectl'; alias kgp='kubectl get pods'; alias kgs='kubectl get svc'
  alias kctx='kubectl config use-context'; alias kns='kubectl config set-context --current --namespace'
  source <(kubectl completion zsh) 2>/dev/null
fi
command -v terraform >/dev/null && { alias tf='terraform'; alias tfp='terraform plan'; alias tfa='terraform apply'; }

# system
alias update='sudo dnf upgrade --refresh -y'
alias jlog='journalctl -xeu'
alias sc='systemctl'; alias scu='systemctl --user'

# ---------- functions ----------
mkcd() { mkdir -p "$1" && cd "$1"; }
extract() {
  case "$1" in
    *.tar.gz|*.tgz) tar xzf "$1";; *.tar.xz) tar xJf "$1";; *.tar.bz2) tar xjf "$1";;
    *.zip) unzip "$1";; *.gz) gunzip "$1";; *.7z) 7z x "$1";; *) echo "unknown archive: $1";;
  esac
}
# fuzzy: git branch switcher, process killer, ripgrep -> open in editor
gb()  { git branch --all | fzf --height 40% | sed 's#remotes/origin/##' | xargs -r git switch; }
fkill() { ps -ef | sed 1d | fzf -m | awk '{print $2}' | xargs -r kill -${1:-9}; }
rgf() { rg --line-number --no-heading "$@" | fzf --delimiter : --preview 'bat --color=always {1} --highlight-line {2}'; }

# ---------- plugins (keep these last) ----------
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh 2>/dev/null
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh 2>/dev/null
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# ---------- prompt ----------
eval "$(starship init zsh)"

alias vim='nvim'; alias vi='nvim'; alias v='nvim'
