#!/bin/bash
set -euo pipefail

if [[ $# -ne 1 || ! $1 =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
  echo 'Usage: ./install.sh FIRE_TV_IP' >&2
  exit 2
fi

for command in adb curl; do
  if ! command -v "$command" >/dev/null; then
    echo "Install $command before running this script. See README.md." >&2
    exit 1
  fi
done

device="$1:5555"
package=io.github.jqssun.airplay
apk=airplay-server-0.0.36.apk
download_dir=$(mktemp -d)
trap 'rm -rf -- "$download_dir"' EXIT

curl --fail --location --silent --show-error --output "$download_dir/$apk" \
  "https://github.com/BrandonLee28/castfiretv-receiver/releases/download/upstream-v0.0.36/$apk"
(
  cd "$download_dir"
  echo "b8c7c595ed93f91562feedce92c27800f08f9c84df424f6ac2045e82324cf2a4  $apk" | shasum -a 256 -c -
)

adb connect "$device"
if [[ $(adb -s "$device" get-state 2>/dev/null) != device ]]; then
  echo 'Confirm ADB Debugging is on and select Allow on the Fire TV prompt, then try again.' >&2
  exit 1
fi

adb -s "$device" install -r "$download_dir/$apk"
adb -s "$device" shell am start -W -n "$package/.MainActivity"
