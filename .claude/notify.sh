#!/bin/bash

# Play a beep sound
afplay /System/Library/Sounds/Glass.aiff 2>/dev/null &

# Show notification using terminal-notifier (more reliable than osascript)
/opt/homebrew/bin/terminal-notifier -title "Claude Code" -message "Ready for input" -sound Glass

# Also print to terminal
echo -e "\n🔔 Claude Code is ready for input\n"
