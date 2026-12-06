#!/bin/sh
# Print installed packages on this Linux server as CSV
# (same columns as the Change Tracking export).
# Usage: sh collect-software.sh > software-$(hostname).csv
host=$(hostname)
echo "Computer,SoftwareName,CurrentVersion,Publisher,SoftwareType"
if command -v dpkg-query >/dev/null 2>&1; then
  dpkg-query -W -f='${Package},${Version},${Maintainer}\n' |
    awk -F, -v h="$host" '{ gsub(/"/, "", $3); printf "%s,%s,%s,\"%s\",Package\n", h, $1, $2, $3 }'
elif command -v rpm >/dev/null 2>&1; then
  rpm -qa --qf '%{NAME},%{VERSION}-%{RELEASE},%{VENDOR}\n' |
    awk -F, -v h="$host" '{ gsub(/"/, "", $3); printf "%s,%s,%s,\"%s\",Package\n", h, $1, $2, $3 }'
else
  echo "dpkg or rpm not found" >&2
  exit 1
fi
