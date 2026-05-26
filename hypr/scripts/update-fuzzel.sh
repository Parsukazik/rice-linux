#!/bin/bash

bg=$(grep '^background=' ~/.cache/wal/colors-fuzzel.ini | cut -d '=' -f2 | sed 's/ff$/cc/')

cat > ~/.config/fuzzel/fuzzel.ini <<EOF
include=/home/sobaka/.cache/wal/colors-fuzzel.ini

[main]
font=JetBrainsMono Nerd Font:size=9
terminal=kitty

width=45
lines=6

horizontal-pad=20
vertical-pad=16

inner-pad=12

layer=overlay

icons-enabled=yes

[border]
width=2
radius=18

[colors]
background=$bg
EOF
