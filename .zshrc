# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME=""

plugins=(git python ssh-agent)

source $ZSH/oh-my-zsh.sh

if command -v nvim &> /dev/null; then
    export EDITOR=nvim
else
    export EDITOR=vim
fi

export PATH="$HOME/.npm-global/bin:$PATH"

# xrandr can't dim outputs under sway, so this goes through the wl-gammarelay-rs
# daemon that sway starts. Arguments: HDMI-A-1 (vertical) then DP-3, 0 to 1.
set-brightness() {
  busctl --user set-property rs.wl-gammarelay /outputs/HDMI_A_1 rs.wl.gammarelay Brightness d "$1" &&
    busctl --user set-property rs.wl-gammarelay /outputs/DP_3 rs.wl.gammarelay Brightness d "$2"
}

# Aliases
alias bottles-cli="flatpak run --command=bottles-cli com.usebottles.bottles"
alias battlenet="bottles-cli run -b WoW -p Battle.net"
alias udasd="sudo paccache -r && sudo pacman -Syu && sudo shutdown now"
alias av="source .venv/bin/activate"
alias make-dark="set-brightness 0.8 0.8"
alias make-darker="set-brightness 0.6 0.8"
alias make-light="set-brightness 1 1"
alias :q="exit"
alias cf="caffeine"
alias copy="xclip -selection clipboard"
alias sz="source ~/.zshrc"
alias protontricks='flatpak run com.github.Matoking.protontricks'
alias protontricks-launch='flatpak run --command=protontricks-launch com.github.Matoking.protontricks'
alias cdwow="cd .var/app/com.usebottles.bottles/data/bottles/bottles/WoW/drive_c/Program\ Files\ \(x86\)/World\ of\ Warcraft/_retail_/"
alias spotify='spotify-launcher --skip-update'

eval "$(starship init zsh)"
