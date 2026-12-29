#!/bin/sh
# @raycast.schemaVersion 1
# @raycast.title Start Screen Recording
# @raycast.mode silent
# @raycast.icon record.circle
exec /usr/bin/osascript -e 'tell application "QuickTime Player"' -e 'activate' -e 'new screen recording' -e 'end tell'
