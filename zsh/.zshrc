# 履歴
export HISTSIZE=10000
export SAVEHIST=10000
export HISTFILE="$HOME/.zsh_history"
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS

# 補完
autoload -Uz compinit
compinit

# Download Znap, if it's not there yet.
# [[ -r ~/Repos/znap/znap.zsh ]] ||
#     git clone --depth 1 -- \
#         https://github.com/marlonrichert/zsh-snap.git ~/Repos/znap
# source ~/Repos/znap/znap.zsh  # Start Znap

# ==============================
# znap (zsh-snap)
# ==============================
if [ -f "$HOME/.znap/znap.zsh" ]; then
  source "$HOME/.znap/znap.zsh"
else
  echo "[zshrc] znap not found. Run install.sh in ~/dotfiles"
fi


# プラグイン定義
if [ -f "$HOME/dotfiles/zsh/plugins.zsh" ]; then
  source "$HOME/dotfiles/zsh/plugins.zsh"
fi

# ==============================
# Prompt (Starship)
# ==============================
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# ==============================
# Alias
# ==============================
alias ll='ls -lh'
alias la='ls -lha'

# exa (ls代替)
if command -v exa >/dev/null 2>&1; then
  alias ls='eza -F'
  alias ll='eza -al --git --icons'
  # alias la='exa -lha'
fi

# git
alias gst='git status'
alias gl='git log --oneline --graph --decorate'

# ==============================
# fzf config
# ==============================
if command -v fzf >/dev/null 2>&1; then
  # brew fzf install で keybindings, completion を入れる前提
  [ -f "${HOMEBREW_PREFIX:-/opt/homebrew}/opt/fzf/shell/key-bindings.zsh" ] && \
    source "${HOMEBREW_PREFIX:-/opt/homebrew}/opt/fzf/shell/key-bindings.zsh"
  [ -f "${HOMEBREW_PREFIX:-/opt/homebrew}/opt/fzf/shell/completion.zsh" ] && \
    source "${HOMEBREW_PREFIX:-/opt/homebrew}/opt/fzf/shell/completion.zsh"
fi
