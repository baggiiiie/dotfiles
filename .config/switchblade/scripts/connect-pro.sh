#!/bin/sh
# @raycast.schemaVersion 1
# @raycast.title Toggle Bluetooth: Baggie's Pro
# @raycast.mode compact
# @raycast.icon headphones
exec /usr/bin/osascript -l JavaScript "$HOME/.config/switchblade/scripts/.lib/bt.js" "Baggie's Pro"
