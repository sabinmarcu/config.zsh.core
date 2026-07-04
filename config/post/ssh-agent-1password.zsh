if [[ -z "$DISABLE_1PASSWORD_SSH_AGENT" ]]; then
  local op_ssh_agent_socket="$HOME/.1password/agent.sock"
  if [[ -S "$op_ssh_agent_socket" ]]; then
    ZDS=$0 debug "Using 1Password SSH agent"
    export SSH_AUTH_SOCK="$op_ssh_agent_socket"
  fi
  unset op_ssh_agent_socket
fi