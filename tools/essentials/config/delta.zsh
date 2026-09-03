# GIT_PAGER overrides the global `core.pager` config below.
if isAgentShell; then
  export GIT_PAGER=cat
  return 0
fi

git config --global core.pager "delta"
git config --global interactive.diffFilter "delta --color-only"

git config --global delta.side-by-side "true"
git config --global delta.line-numbers "true"
git config --global delta.navigate "true"
