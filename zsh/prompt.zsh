# Put your custom themes in this folder.

# Load version control information
autoload -Uz vcs_info
autoload -U colors && colors
precmd() { 
	vcs_info
	prompt_host
	prompt_symbol
}

# Format the vcs_info_msg_0_ variable
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:*' unstagedstr ' *'
zstyle ':vcs_info:*' stagedstr ' +'
zstyle ':vcs_info:git:*' formats ' [%b%m%u%c]'

# Set up the prompt (with git branch name)
setopt PROMPT_SUBST

precmd_functions=("_exit_status" ${precmd_functions[@]})

function _exit_status() {
  local MIKE_PROMPT_LAST_EXIT_status=$?

  export MIKE_PROMPT_LAST_EXIT=""
  if [ -z "${MIKE_PROMPT_LAST_EXIT_status}" ]; then
    MIKE_PROMPT_LAST_EXIT=""
  elif (( MIKE_PROMPT_LAST_EXIT_status != 0 )); then
    local description

    # Let's be comprehensive
    case $MIKE_PROMPT_LAST_EXIT_status in
      # Signals are 128 + signal value, we translate back to the signal name
      $((128 + 1))  ) description="SIGHUP";;
      $((128 + 2))  ) description="SIGINT";;
      $((128 + 3))  ) description="SIGQUIT";;
      $((128 + 4))  ) description="SIGILL";;
      $((128 + 5))  ) description="SIGTRAP";;
      $((128 + 6))  ) description="SIGABRT";;
      $((128 + 7))  ) description="SIGEMT";;
      $((128 + 8))  ) description="SIGFPE";;
      $((128 + 9))  ) description="SIGKILL";;
      $((128 + 10)) ) description="SIGBUS";;
      $((128 + 11)) ) description="SIGSEGV";;
      $((128 + 12)) ) description="SIGSYS";;
      $((128 + 13)) ) description="SIGPIPE";;
      $((128 + 14)) ) description="SIGALRM";;
      $((128 + 15)) ) description="SIGTERM";;
      $((128 + 16)) ) description="SIGURG";;
      $((128 + 17)) ) description="SIGSTOP";;
      $((128 + 18)) ) description="SIGTSTP";;
      $((128 + 19)) ) description="SIGCONT";;
      $((128 + 20)) ) description="SIGCHLD";;
      $((128 + 21)) ) description="SIGTTIN";;
      $((128 + 22)) ) description="SIGTTOU";;
      $((128 + 23)) ) description="SIGIO";;
      $((128 + 24)) ) description="SIGXCPU";;
      $((128 + 25)) ) description="SIGXFSZ";;
      $((128 + 26)) ) description="SIGVTALRM";;
      $((128 + 27)) ) description="SIGPROF";;
      $((128 + 28)) ) description="SIGWINCH";;
      $((128 + 29)) ) description="SIGINFO";;
      $((128 + 30)) ) description="SIGUSR1";;
      $((128 + 31)) ) description="SIGUSR2";;
      # All other cases. While ZSH may have specific errors for lack of permissions
      # the script itself may define these, to be conservative, just output the
      # number.
      *)              description="${MIKE_PROMPT_LAST_EXIT_status}";;
    esac
    MIKE_PROMPT_LAST_EXIT=" %B%F{#626}${description}%f%b"
  fi;
}

get_host_domain() {
	os=$(uname)
	if [[ "$os" == 'Linux' ]]
	then
		a=$(hostname -A)
		a=$(echo ${a}  | awk '{print $1}')
		echo  ${a#*.}
	else
		hostname -d
	fi
}

prompt_host() {
	h=$(hostname -s)
	d=$(get_host_domain)
	if [[ $d == "$HOST" ]]
	then
		export MIKE_PROMPT_HOST="local"
		return 0
	fi
	export MIKE_PROMPT_HOST=$h
}

prompt_symbol() {
	me=$(whoami)
	if [[ "$me" == 'root' ]]
	then
		export MIKE_PROMPT_SYMBOL=" %F{magenta}$%f "
		return 0
	fi
	export MIKE_PROMPT_SYMBOL=" %F{cyan}$%f "
}

PROMPT="\${MIKE_PROMPT_PREFIX}%{$fg[red]%}%n%{$reset_color%}@%{$fg[green]%}\${MIKE_PROMPT_HOST} %{$fg[yellow]%}%(5~|%-2~/.../%2~|%4~)%{$reset_color%} %\${vcs_info_msg_0_}\${MIKE_PROMPT_LAST_EXIT}\${MIKE_PROMPT_SYMBOL}"
