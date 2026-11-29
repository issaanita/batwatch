#!/bin/bash

# fallback.sh
# Notes
# Skill #2: what if a dependency is missing?

# command -v prints where a tool is installed
# if the tool is missing it prints nothing
command -v awk
command -v bc

# the exit status is a yes/no result so use directly in if/else statement

# use awk if installed
if command -v awk; then
    awk 'BEGIN { printf "%.2f\n", 10 / 3 }'
    
    # otherwise use bc
elif command -v bc; then
    echo "scale=2; 10 / 3" | bc
    
    # otherwise use bash
else
    # bash can't do decimals
    echo $(( 10 / 3 ))
fi


# Battery health

BASE="/sys/class/power_supply/BAT0"

# What's the battery's current full-charge capacity?
FULL=$(cat "$BASE/charge_full")

# What was the battery's original designed capacity?
DESIGN=$(cat "$BASE/charge_full_design")

# same fallback logic applied to health and wear

if command -v awk; then
    HEALTH=$(awk "BEGIN { printf \"%.2f\", $FULL * 100 / $DESIGN }")
    WEAR=$(awk "BEGIN { printf \"%.2f\", ($DESIGN - $FULL) * 100 / $DESIGN }")
    
elif command -v bc; then
    HEALTH=$(echo "scale=2; $FULL * 100 / $DESIGN" | bc)
    WEAR=$(echo "scale=2; ($DESIGN - $FULL) * 100 / $DESIGN" | bc)

else
    HEALTH=$((FULL * 100 / DESIGN))
    WEAR=$(((DESIGN - FULL) * 100 / DESIGN))
fi


echo "Battery health: ${HEALTH}%"
echo "Wear level: ${WEAR}%"