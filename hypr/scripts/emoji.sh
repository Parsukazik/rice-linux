#!/bin/bash

emoji=$(grep -v '^#' /usr/share/unicode/emoji-test.txt \
| grep '; fully-qualified' \
| awk -F '#' '{print $2}' \
| awk '{print $1" "$2}' \
| fuzzel --dmenu --prompt "emoji> ")

emoji=$(echo "$emoji" | awk '{print $1}')

[ -z "$emoji" ] && exit

echo -n "$emoji" | wl-copy
wtype "$emoji"
