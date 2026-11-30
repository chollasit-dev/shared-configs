# Common
alias c='clear'

alias glog="git log --graph --topo-order --pretty='%w(100,0,6)%C(yellow)%h%C(bold)%C(black)%d %C(cyan)%ar %C(green)%an%n%C(bold)%C(white)%s %N' --abbrev-commit"

alias ls='ls -Ahlrt'
alias lsd='lsd -AFl --total-size --group-directories-first --blocks=user,size,name,links,git --hyperlink=always'
alias lsd2='lsd -AFl --tree --depth=2 --total-size --group-directories-first --blocks=user,size,name,links,git --hyperlink=always'
alias lsding='lsd -AFl --tree --depth=2 --total-size --group-directories-first --blocks=user,size,name,links,git -I .git -I node_modules --hyperlink=always'
alias tree='tree -aFpsu -L 1'
alias tree2='tree -aFpsu -L 2'

alias t='tmux-sessionizer'

alias wget-staticweb='wget --convert-links --mirror --page-requisites --no-clobber --no-parent --domains'

# Laptop
alias disable-touchpad='hyprctl eval "hl.device({ name = \"syna2ba6:00-06cb:cefe-touchpad\", enabled = false })"'
alias enable-touchpad='hyprctl eval "hl.device({ name = \"syna2ba6:00-06cb:cefe-touchpad\", enabled = true })"'
