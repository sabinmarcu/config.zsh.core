if [ -z $ZSH_COMPINIT_DONE ]; then
	autoload -Uz compinstall
	autoload -Uz compinit && compinit
	autoload -U +X bashcompinit && bashcompinit
	export ZSH_COMPINIT_DONE=true
fi
