#!/bin/sh
# @raycast.schemaVersion 1
# @raycast.title Start Audio Recording
# @raycast.mode silent
# @raycast.icon waveform
exec /usr/bin/osascript -e 'tell application "QuickTime Player"' -e 'activate' -e 'new audio recording' -e 'end tell'
