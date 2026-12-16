# Work machine only: Pi with the runbook's calls tool, in the Fanfare workspace. The tool is satchel's
# runbook/calls branch, checked out at ~/Code/runbook-calls (a git worktree of ~/Code/satchel).
# Run it in a Herdr terminal on this machine and press ctrl+shift+r there for the card, queue and screenshot panes.
function calls --description "Pi with the runbook calls tool, in the Fanfare workspace"
    set -l ext ~/Code/runbook-calls/work/pi/runbook-calls/extension/index.ts
    if not test -f $ext
        echo "calls: $ext is missing; check out satchel's runbook/calls branch at ~/Code/runbook-calls" >&2
        return 1
    end
    # The Claude bridge gives up on a turn after 90 s with no output; Opus thinking through a card can take longer.
    set -q CLAUDE_BRIDGE_STREAM_IDLE_TIMEOUT; or set -lx CLAUDE_BRIDGE_STREAM_IDLE_TIMEOUT 5m
    cd ~/Code/huginn/projects/operation-fanfare; and pi -e $ext $argv
end
