#!/bin/bash

# if one argument, add it as an instrument
# Make no duplicates

if [ $# -eq 1 ]; then
	# command substitution
	# initialize with $() if variable is set to an output
	COUNT=$(grep -i "$1-" Instruments.txt | wc -l)
	if [[ $COUNT -ne 0 ]]; then
		echo "Instrument already exists"
		exit 1
	fi
	
	# The info each instrument holds in the txt file
	# Name-Mon-Tue-Wed-Thu-Fri-Sat-Sun-LastWeek-Streak-PracticedToday
	echo "$1-0-0-0-0-0-0-0-0-0-0-0" >> Instruments.txt
	exit 0

# if two arguments, the second one the number of minutes added
# Keep track of what day it is and add to that day
# Add the number to whatever number is already there, don't replace
elif [ $# -eq 2 ]; then
	COUNT=$(grep -i -E "^$1-" Instruments.txt | wc -l)
	if [ "$COUNT" -eq "0" ]; then
		echo "Instrument does not exist"
		exit 1
	fi
	if [ "$COUNT" -gt "1" ]; then
		echo "ERROR: Duplicate Instrument"
		exit 1
	fi

	NAME=$1
	MINUTES=$2
	DAY=$(date +%u)     
        let DAY=$DAY+1  
 
        # put each line of the txt file into a temp file
	# if the line has the right name, alter the line before adding it
	# replace txt file with tmp file	
	TMP=$(mktemp)
        awk -F'-' -v OFS='-' -v name="$NAME" -v day="$DAY" -v minutes="$MINUTES" '
                tolower($1) == tolower(name) {$day += minutes 
			if ($11 == 0) { $10++; $11 = 1 }
			if ($10 > $12) { $12 = $10 }	
                }
                { print }' "Instruments.txt" > "$TMP" && mv "$TMP" "Instruments.txt"
        exit 0


# not 1 or 2 arguments, give a usage message
else
	echo "Usage: ./add.sh instrumentName { |minutesPracticed}"
	exit 1
fi



