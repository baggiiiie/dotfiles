#!/bin/sh
# @raycast.schemaVersion 1
# @raycast.title Start Movie Recording
# @raycast.mode silent
# @raycast.icon video.fill
exec /usr/bin/osascript -e 'tell application "QuickTime Player"' -e 'activate' -e 'new movie recording' -e 'end tell'
