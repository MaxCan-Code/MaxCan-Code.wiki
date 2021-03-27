# https://wiki.archlinux.org/index.php/zsh#Simple_.zshrc
autoload -Uz compinit promptinit
compinit -u
promptinit

zstyle ':completion:*' menu  select
prompt adam2

# https://wiki.archlinux.org/index.php/zsh#Fish-like_syntax_highlighting_and_autosuggestions
source /usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh
