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

while true; do
    PROMPT=$(cat "$RALPH_DIR/prompt.md")

    # Run Claude while writing the process id into the pid file, so that it can be 'killed' when it's done
    claude --permission-mode acceptEdits "$PROMPT" &
    echo $! > "$PID_FILE"
    wait $!
    rm -f "$PID_FILE"

    # Sleep for a second to allow the user to exit by mashing Control+C
    sleep 1
done
