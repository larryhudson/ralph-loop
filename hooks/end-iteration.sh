#!/bin/bash

# To install, add this to 'hooks' inside .claude/settings.json or .claude/settings.local.json
#     "Stop": [
#      {
#        "hooks": [
#          {
#            "command": ".ralph/hooks/end-iteration.sh",
#            "type": "command"
#          }
#        ]
#      }
#    ]


# Read hook input from stdin
input=$(cat)

# Check if stop hook is already active (prevent infinite loops)
stop_hook_active=$(echo "$input" | jq -r '.stop_hook_active // false')
if [ "$stop_hook_active" = "true" ]; then
  # Still kill the process if we're in a loop
  if [ -f .ralph/ralph.pid ]; then
    kill $(cat .ralph/ralph.pid) 2>/dev/null
    rm -f .ralph/ralph.pid
  fi
  exit 0
fi

# Check if we're in a ralph loop (ralph.pid exists)
if [ ! -f .ralph/ralph.pid ]; then
  exit 0
fi

# Check if there are uncommitted changes
if [ -n "$(git status --porcelain)" ]; then
  cat <<EOF
{
  "decision": "block",
  "reason": "The git working directory is not clean. You must commit all changes before ending the iteration. Run 'git status' to see what needs to be committed, then 'git add -A' and 'git commit' with a descriptive message."
}
EOF
  exit 0
fi

# Git is clean - kill the process to end the Ralph iteration
kill $(cat .ralph/ralph.pid) 2>/dev/null
rm -f .ralph/ralph.pid

exit 0
