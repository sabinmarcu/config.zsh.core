ZDS=$0 debug Compinit
autoload -Uz compinstall

if [ -z $ZSH_COMPINIT_DONE ]; then
	autoload -Uz compinit && compinit
	autoload -U +X bashcompinit && bashcompinit
	export ZSH_COMPINIT_DONE=true
fi

