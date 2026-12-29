#!/bin/sh
# @raycast.schemaVersion 1
# @raycast.title Add Reminder
# @raycast.mode compact
# @raycast.icon checkmark.circle
# @raycast.argument1 {"type":"text","placeholder":"Reminder"}
/usr/bin/osascript - "$1" <<'A' >/dev/null && echo "Added: $1"
on run argv
  tell application "Reminders" to make new reminder with properties {name:item 1 of argv}
end run
A
