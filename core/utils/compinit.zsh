ZDS=$0 debug Compinit

autoload -Uz compinstall
autoload -Uz compinit

if ! (( $+functions[compdef] )); then
	compinit
	if ! (( $+functions[compdef] )); then
		ZDS=$0 debug "compinit did not define compdef; retrying with -i"
		compinit -i
	fi
	autoload -U +X bashcompinit && bashcompinit
	if (( $+functions[compdef] )); then
		export ZSH_COMPINIT_DONE=true
	fi
fi

function ensureCompinit {
	if (( $+functions[compdef] )); then
		export ZSH_COMPINIT_DONE=true
		return 0
	fi
	return 1
}
_cleanup ensureCompinit

