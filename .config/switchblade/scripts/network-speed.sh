#!/bin/sh
# @raycast.schemaVersion 1
# @raycast.title Network Speed
# @raycast.description Download, upload and latency via networkQuality (about 10 s)
# @raycast.mode compact
# @raycast.icon wifi
# @raycast.keywords speedtest speed test internet
# Stays under Switchblade's 15-second script limit.
out=$(/usr/bin/networkQuality -M 9 -c 2>/dev/null) || { echo "Speed test failed" >&2; exit 1; }
msg=$(printf '%s' "$out" | /usr/bin/jq -er 'select(.dl_throughput and .ul_throughput) | "↓ \(.dl_throughput/1e6|round) Mbps  ↑ \(.ul_throughput/1e6|round) Mbps  \((.base_rtt // 0)|round) ms"') || { echo "No measurements returned" >&2; exit 1; }
echo "$msg"
/usr/bin/osascript -e 'on run a' -e 'display notification (item 1 of a) with title "Network Speed"' -e 'end run' "$msg" >/dev/null 2>&1 || true
