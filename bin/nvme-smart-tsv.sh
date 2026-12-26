#!/bin/sh
set -eu
input="$(cat)"
[ -z "$input" ] && exit 0
printf '%s\n' "$input" | awk -F':' '
  /Temperature|Percentage Used|Available Spare/ {
    gsub(/^[ \t]+|[ \t]+$/, "", $2)
    printf "%s\t%s\n", $1, $2
  }'