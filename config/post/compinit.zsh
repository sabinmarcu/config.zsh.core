if [ -z $ZSH_COMPINIT_DONE ]; then
	compinit
	bashcompinit
	export ZSH_COMPINIT_DONE=true
fi
