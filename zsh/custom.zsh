PATH=$PATH:$HOME/golang/bin:$HOME/golang/go/bin:$HOME/bin:$HOME/.local/go/bin

# HSTR configuration - add this to ~/.zshrc
alias hh=hstr                    # hh to be alias for hstr
setopt histignorespace           # skip cmds w/ leading space from history
export HSTR_CONFIG=hicolor       # get more colors
hstr_no_tiocsti() {
    zle -I
    { HSTR_OUT="$( { </dev/tty hstr ${BUFFER}; } 2>&1 1>&3 3>&- )"; } 3>&1;
    BUFFER="${HSTR_OUT}"
    CURSOR=${#BUFFER}
    zle redisplay
}
zle -N hstr_no_tiocsti
bindkey '\C-r' hstr_no_tiocsti
export HSTR_TIOCSTI=n

alias gnome-software="lxqt-sudo gnome-software"
alias partitionmanager="lxqt-sudo partitionmanager"

mike-git-merge() {
	main=$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null)
	main=${main#origin/}
	main=${main:-master}
	current=$(git branch --show-current)
	if [[ "$1" == "" ]]
	then
		echo "Usage: $0 <comment>"
		return 1
	fi
	echo "$current => $main: $1"
	git checkout $main
	git pull main-origin master
	git merge --squash $current
	git commit -m "$1"
	git push
	git checkout $current
	git merge $main $current
}
