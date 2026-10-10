#/bin/bash
setxkbmap -query | grep -q us && setxkbmap es || setxkbmap us
