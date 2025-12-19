#!/bin/bash

# VibeTap hook: Track file changes for test suggestion context
# This hook runs after Write or Edit tool usage

# Read the hook input from stdin
INPUT=$(cat)

# Extract file path from tool input
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // ""' 2>/dev/null)

if [ -z "$FILE_PATH" ]; then
  exit 0
fi

# Skip test files, configs, and non-code files
if [[ "$FILE_PATH" =~ \.(test|spec)\. ]] || \
   [[ "$FILE_PATH" =~ __tests__/ ]] || \
   [[ "$FILE_PATH" =~ \.config\. ]] || \
   [[ "$FILE_PATH" =~ \.(md|json|yaml|yml|lock)$ ]] || \
   [[ "$FILE_PATH" =~ node_modules/ ]] || \
   [[ "$FILE_PATH" =~ \.git/ ]]; then
  exit 0
fi

# Ensure .vibetap directory exists
mkdir -p "$HOME/.vibetap"

# Log the modification for VibeTap context
echo "$(date -Iseconds) $FILE_PATH" >> "$HOME/.vibetap/recent-changes.log"

# Keep only last 100 entries
tail -n 100 "$HOME/.vibetap/recent-changes.log" > "$HOME/.vibetap/recent-changes.log.tmp" 2>/dev/null
mv "$HOME/.vibetap/recent-changes.log.tmp" "$HOME/.vibetap/recent-changes.log" 2>/dev/null

exit 0
