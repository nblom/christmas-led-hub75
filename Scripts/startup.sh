#!/usr/bin/bash

# Check if current month is November (month 11)
let MONTH=$(date +%m)
let DAY=$(date +%d)

# Use Converted folder as default
FILE="Converted/*"

if [ "$MONTH" = "11" ]; then
    # Select a random file from November folder
    FILE=$(ls November/* 2>/dev/null | shuf -n 1)
    if [ -z "$FILE" ]; then
        # Fallback to Converted if November folder is empty
        FILE="Converted/*"
    fi
elif [ "$MONTH" = "12" ]; then
    if [ "$DAY" -eq "24" ]; then
        FILE="Missing_Santa/*"
    fi
    if [ "$DAY" -gt "24" ]; then
        FILE="Vacation_Santa/*"
    fi
elif [ "$MONTH" = "1" ]; then
    FILE="Vacation_Santa/*"
fi

../rpi-rgb-led-matrix/utils/led-image-viewer \
--led-limit-refresh=200 \
--led-cols 64 \
--led-rows 32 \
--led-slowdown-gpio=4 \
--led-chain=2 \
--led-parallel=2 \
--led-brightness=75 \
-D4 \
-V10 \
-f \
-s \
$FILE
