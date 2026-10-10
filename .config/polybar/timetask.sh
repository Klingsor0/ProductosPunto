#/bin/bash 
( timew| tee /dev/fd/3 | head -1 | awk -F '"' '{print $3}') 3> >( tail -1 | awk '{print $2}' ) | tr '\n' ' '

