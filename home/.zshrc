# 1. Enable Starship Prompt
if (( $+commands[starship] )); then
    eval "$(starship init zsh)"
fi

# 2. Enable Plugin
[[ -r /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -r /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# I use Arch, BTW! :)
(( $+commands[figlet] )) && (( $+commands[lolcat] )) && alias btw="figlet -f slant 'I use Arch, BTW' | lolcat"

# Cowsay :))
(( $+commands[trans] )) && alias translate="/usr/bin/trans -b :vi"
if (( $+commands[fortune] )) && (( $+commands[cowsay] )) && (( $+commands[trans] )); then
    alias tuxsay="fortune | translate | cowsay -f tux"
    alias dragonsay="fortune | translate | cowsay -f dragon"
elif (( $+commands[fortune] )) && (( $+commands[cowsay])); then
    alias tuxsay="fortune | cowsay -f tux"
    alias dragonsay="fortune | cowsay -f dragon"
fi
(( $+commands[fortune] )) && (( $+commands[cowsay] )) && alias _cowsay="fortune | cowsay"

# Alias bổ sung
alias ls="ls --color=auto"
alias ll="ls -l"
alias la="ls -a"
alias lla="ls -la"
