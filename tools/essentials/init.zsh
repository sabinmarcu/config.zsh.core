local ds=$(debugScope $0)
ZDS=$0 debug Determining essentials for OS="$ZSH_PLATFORM"

if resolve "tools.essentials.${ZSH_PLATFORM}" > /dev/null; then
  ZDS=$0 debug Loading essentials from tools.essentials.${ZSH_PLATFORM}
  import "tools.essentials.${ZSH_PLATFORM}"
else
  echo $(error "Couldn't find essentials for your OS")
fi

function _runTools {
  ZDS=$ds debug Looking for tools
  if resolve presets.tools > /dev/null; then
    ZDS=$ds debug Loading tools from presets.tools
    import presets.tools
  fi

  ZDS=$ds debug Ensuring essential tools
  for tool package in ${(@kv)tools}; do
    if $(shouldUpdate); then
      ZDS=$ds debug "Ensuring $(style_text orange underlined -- $tool) (package: $(style_text orange dim -- $package))"
      if ! command -v $tool &> /dev/null; then
        echo $(warn "Tool $(style_text underlined -- $tool) is not installed. Installing package $(style_text dim -- $package) to fix")
        omninstall $package
      fi
    fi
    if command -v $tool &> /dev/null && resolve "tools.essentials.config.${tool}" > /dev/null; then
      ZDS=$ds debug "Configuring $(style_text underlined -- $tool)"
      import "tools.essentials.config.${tool}"
    fi
  done
}
_cleanup _runTools
