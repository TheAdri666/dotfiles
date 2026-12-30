#!/bin/bash

# Check if a terminal emulator name is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <terminal_emulator>"
    exit 1
fi

# Store the terminal emulator name in a variable
TERMINAL_EMULATOR=$1

# Check that both programs are installed
for program in "$TERMINAL_EMULATOR" ranger; do
    if ! command -v "$program" > /dev/null; then
        echo "Can't find $program. Please install it to use this feature."
        exit 2
    fi
done

# Open ranger in workspace 9
result=$(hyprctl dispatch "hl.dsp.exec_cmd('$TERMINAL_EMULATOR -e ranger', { workspace = '9' })")
if [ "$result" != "ok" ]; then
    echo "Failed to open ranger with $TERMINAL_EMULATOR: $result"
    exit 3
fi
