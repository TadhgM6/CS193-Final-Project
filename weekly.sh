#!/bin/bash

# What needs to be done every week, Sunday night
# Add together the practice time for each instrument
# Put that number into last week's practice
# Set all the numbers of this week to 0

TMP=$(mktemp)
WEEK_TOTAL=0

awk -F'-' -v OFS='-' -v total="$WEEK_TOTAL" '{ total+=$2; total+=$3; total+=$4; total+=$5; total+=$6; total+=$7; total+=$8; $9=total; $2=0; $3=0; $4=0; $5=0; $6=0; $7=0; $8=0; total=0 }
        { print }' "Instruments.txt" > "$TMP" && mv "$TMP" "Instruments.txt"
exit 0

