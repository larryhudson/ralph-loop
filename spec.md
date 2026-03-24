# Ralph Loop

## Specification

Ralph Loop is an autonomous coding assistant loop powered by Claude Code. It runs Claude iteratively, each time reading a spec and doing one focused task, committing the result, then looping again.

### Key features

- Reads a `spec.md` living document each iteration
- Picks the most important next task and executes it
- Updates the spec with what was done (append-only work log)
- Commits changes and loops
- Stop hook blocks ending an iteration with uncommitted changes

### Acceptance criteria

- User can clone the repo, copy it into `.ralph/` in their project, and run `bash .ralph/run-loop.sh` to start the loop
- If no `spec.md` exists, the loop starts an interactive setup session
- Each iteration prints a clear header with iteration number, timestamp, and spec title
- The stop hook blocks Claude from stopping until all changes are committed
- The loop can be stopped by pressing Ctrl+C during the 3-second pause between iterations

## Implementation Status

- `run-loop.sh`: Main loop script with iteration counter and timestamps
- `prompt.md`: Ralph's per-iteration instructions
- `setup-prompt.md`: Interactive spec creation prompt
- `hooks/end-iteration.sh`: Stop hook that enforces clean commits
- `README.md`: Project documentation

## Remaining Work

- Add `--spec` flag to allow specifying a custom spec path
- Add a `--dry-run` flag to preview what Ralph would do without executing
- Improve README with animated GIF or demo output

## Work Log

### 2026-03-24
- Task: Add iteration counter, timestamps, and longer pause between iterations
- Result: Modified `run-loop.sh` to print iteration number and timestamp at the start of each loop; extended inter-iteration sleep from 1s to 3s with a status message
- Notes: Makes it easier to track progress and catch Ctrl+C to stop the loop
- Decisions: 3s pause felt like a reasonable balance between responsiveness and giving the user time to stop

### 2026-03-24 (iteration 2)
- Task: Create spec.md for the ralph-loop project itself
- Result: Created this spec.md documenting the project specification, current implementation status, remaining work, and work log
- Notes: No spec existed yet; this establishes the foundation for future iterations
- Decisions: Kept spec focused on user-visible acceptance criteria rather than internal implementation details

### 2026-03-24 (iteration 3)
- Task: Show spec title in iteration header
- Result: Updated `run-loop.sh` to extract the first H1 heading from `spec.md` and display it in the iteration header line, e.g. `=== Ralph iteration 1 (2026-03-24 12:00:00) — My Project ===`
- Notes: Falls back gracefully to the original format if no spec exists or has no H1 heading
- Decisions: Used `grep -m1` + `sed` for portability; kept it in the bash script rather than adding a dependency
