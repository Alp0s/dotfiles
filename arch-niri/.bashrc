#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

export EDITOR=nvim
export VISUAL=nvim
alias ls='eza'
alias la='eza -la'
alias ll='eza -l'
alias lt='eza --tree'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
