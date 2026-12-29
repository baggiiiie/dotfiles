#!/bin/sh
# @raycast.schemaVersion 1
# @raycast.title Format Clipboard JSON
# @raycast.mode compact
# @raycast.icon curlybraces
# Invalid JSON leaves the clipboard untouched.
export LANG=en_US.UTF-8
if out=$(/usr/bin/pbpaste | /usr/bin/jq . 2>/dev/null) && [ -n "$out" ]; then
  printf '%s' "$out" | /usr/bin/pbcopy
  echo "JSON formatted"
else
  echo "Clipboard is not valid JSON" >&2
  /usr/bin/osascript -e 'display notification "Clipboard is not valid JSON" with title "Format JSON"'
  exit 1
fi
