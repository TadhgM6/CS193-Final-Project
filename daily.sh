#!/bin/bash

# Things that need to be done daily for EVERY instrument
# Check if that instrument has been practiced today
# If not, set the streak to 0
# Set practicedToday to 0

TMP=$(mktemp)
awk -F'-' -v OFS='-' '{if ($11 == 0) { $10 = 0 }  $11 = 0 }
        { print }' "Instruments.txt" > "$TMP" && mv "$TMP" "Instruments.txt"
        exit 0
