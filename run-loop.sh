#!/bin/bash

RALPH_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PID_FILE="$RALPH_DIR/ralph.pid"

# When the script exits, remove the pid file
trap 'rm -f "$PID_FILE"' EXIT

# Check that spec.md exists - if not, start an interactive session to create one
if [ ! -f "$RALPH_DIR/spec.md" ]; then
    echo "No spec.md found. Starting interactive session to create one..."
    SETUP_PROMPT=$(cat "$RALPH_DIR/setup-prompt.md")
    claude "$SETUP_PROMPT"

    # After the setup session, check if spec.md was created
    if [ ! -f "$RALPH_DIR/spec.md" ]; then
        echo "spec.md was not created. Exiting."
        exit 1
    fi
fi

echo "Starting Ralph loop..."

ITERATION=0
while true; do
    ITERATION=$((ITERATION + 1))
    echo ""

    # Extract the spec title (first H1 heading) for display
    SPEC_TITLE=""
    if [ -f "$RALPH_DIR/spec.md" ]; then
        SPEC_TITLE=$(grep -m1 '^# ' "$RALPH_DIR/spec.md" | sed 's/^# //')
    fi

    if [ -n "$SPEC_TITLE" ]; then
        echo "=== Ralph iteration $ITERATION ($(date '+%Y-%m-%d %H:%M:%S')) — $SPEC_TITLE ==="
    else
        echo "=== Ralph iteration $ITERATION ($(date '+%Y-%m-%d %H:%M:%S')) ==="
    fi

    PROMPT=$(cat "$RALPH_DIR/prompt.md")

    # Run Claude while writing the process id into the pid file, so that it can be 'killed' when it's done
    claude --permission-mode acceptEdits "$PROMPT" &
    echo $! > "$PID_FILE"
    wait $!
    rm -f "$PID_FILE"

    # Sleep to allow the user to exit by pressing Ctrl+C
    echo ""
    echo "Iteration $ITERATION complete. Press Ctrl+C to stop, or wait 3 seconds to continue..."
    sleep 3
done
