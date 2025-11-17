export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="palp"

plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

ZSH_AUTOSUGGEST_USE_ASYNC=1

alias xx='exit'
alias sybau='sudo pacman -Syu'

setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_FIND_NO_DUPS
setopt EXTENDED_HISTORY

bindkey -r '^S'

# if [ "$TERM_PROGRAM" != "vscode" ] && command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
#     tmux attach-session -t s1 || tmux new-session -s s1
# fi

if [ "$TERM_PROGRAM" != "vscode" ] && command -v fastfetch &> /dev/null; then
    fastfetch
fi

function tm() {
  if [ "$TERM_PROGRAM" != "vscode" ] && command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
    tmux attach-session -t main || tmux new-session -s main
  fi
}

function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
  echo -ne "\e[5 q"
}

function ch() {
  if [[ "$1" == "-n" ]]; then
    cd ~;
    yes | history -c && fc -p;
    nohup kitty --start-as maximized >/dev/null 2>&1 &;
    disown;
    exit
  else
    yes | history -c && fc -p;
    exit
  fi
}

function adbscr() {
  local host="${1:-${IP:-192.168.1.100}}"
  local port out;

  if ! command -v nmap >/dev/null 2>&1; then
    echo "Error: nmap not installed"
    return 1
  fi

  while read -r port; do
    [ -z "$port" ] && continue
    printf "Trying %s:%s" "$host" "$port"
    out=$(timeout 6 adb connect "$host:$port" 2>&1) || true

    if printf '%s' "$out" | grep -qiE 'connected to|already connected to'; then
      echo " - OK :)"
      # mirror.sh
      return 0
    else
      echo " - Nope :("
      adb disconnect "$host:$port" >/dev/null 2>&1 || true
    fi
  done < <(nmap "$host" -p30000-60000 --open -Pn -T4 2>/dev/null | awk '/\/tcp/ {print $1}')

  echo "Check Debug Wireless, none of the available ports are ADB"
  return 2
}
