function isAgentShell {
  if [ ! -z "$ZSH_DISABLE_AGENT_SHELL" ]; then
    return 1
  fi
  local markers=(
    ZSH_FORCE_AGENT_SHELL
    AI_AGENT
    COPILOT_AGENT
    VSCODE_AGENT_ZSH_FIXUPS
    CLAUDECODE
    CLAUDE_CODE_ENTRYPOINT
    CURSOR_AGENT
    CURSOR_TRACE_ID
    AIDER_CHAT
    GEMINI_CLI
    CODEX_SANDBOX
    OPENCODE
    REPLIT_AGENT
  )
  local marker
  for marker in $markers; do
    if [ ! -z "${(P)marker}" ]; then
      return 0
    fi
  done
  return 1
}

# Agents invoke tools by name and expect their real behaviour, so aliases such
# as `cat` -> `bat` (paged output) must not apply in agent-driven shells.
# Tool specific reactions (pagers, env vars) belong in each tool's config.
function _applyAgentShellFixups {
  isAgentShell || return 0
  export ZSH_AGENT_SHELL=1
  ZDS=$0 debug "Agent shell detected, disabling aliases"
  unalias -m '*' &> /dev/null
  unalias -sm '*' &> /dev/null
  # Covers aliases registered later by deferred plugins.
  unsetopt aliases
}
_cleanup _applyAgentShellFixups
