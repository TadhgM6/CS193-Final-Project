#!/bin/bash

# if one argument, add it as an instrument
# Make no duplicates

if [ $# -eq 1 ]; then
	# pretty sure it's Command Substitution, set variable to output
	COUNT=$(grep -i "$1" Instruments.txt | wc -l)
	if [[ $COUNT -ne 0 ]]; then
		echo "Instrument already exists"
		exit 1
	fi
	
	echo "$1-10-20-30-40-50-60-70-l0-r0-yf" >> Instruments.txt
	exit 1

# if two arguments, the second one the number of minutes added
# Keep track of what day it is and add to that day
# Add the number to whatever number is already there, don't replace
elif [ $# -eq 2 ]; then
	COUNT=$(grep -i -E "^$1" Instruments.txt | ex -l)
	if [ "$COUNT" -eq "0" ]; then
		echo "Instrument does not exist"
		exit 1
	fi
	if [ "$COUNT" -gt "1" ]; then
		echo "ERROR: Duplicate Instrument"
		exit 1
	fi

	MINUTES=$2
	DAY=$(date +%u)
	DAY_TOTAL=$(grep "$1" Instruments.txt)
	exit 1
# not 1 or 2 arguments, throw an error with mediocre instructions
else
	echo "Usage: ./add.sh instrumentName { |minutesPracticed}"
	exit 1
fi



