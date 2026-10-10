#!/bin/bash

#############################################################################
#																			#
#						Navi follows you in the 							#
#					moves you do between your desktops						#
#								(BSPWM)										#
#					This program uses xwintools and bspc 					#
#																			#
#############################################################################

# declare the name of a temporal file that its existence helps for the bottom like way that the scripts starts and finishes.
FILE=/tmp/$(basename $0).pid

cleanup() {
		rm -f $FILE
		exit
}

# trap would receive the enumerated signals and do the functions
trap "cleanup" 0 2 15

# verifies the existence of the temp., if already exists then sends the signal to finish the respectively running program of the temp and exit. If not just conceives its temp with its pid
[[  -e $FILE  ]] &&  kill -15 $(cat $FILE)  && exit 3 || echo $$>$FILE

# gets the name of the window that's gonna follow you
NAVI=$(xwininfo | grep -Eom1 [0-9]x[0-9a-z]{7} )

# the while will run in a subprocess, because in other way the trap's command won't execute after the while finishes, that's basically never
( bspc subscribe desktop_focus | while read line; do 
		
		[[ ! -e $FILE ]] && cleanup
		echo $line | cut -d" " -f3 | xargs -i bspc node $NAVI -d {} 
done ) &
# wait the subprocess to finish
wait $! 2>/dev/null

cleanup
