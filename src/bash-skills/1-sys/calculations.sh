#!/bin/bash

# Battery Health
# Reference: vfs.sh

# !bug: note:
# this code produces a bug because echo only prints text
# echo doesn't handle calculation
# HEALTH and WEAR now hold the formulas as plain text not in numbers

# What's the battery's current full charge capacity?
cat "/sys/class/power_supply/BAT0/charge_full"
# Then store the result in a variable for later use:
FULL=$(cat "/sys/class/power_supply/BAT0/charge_full")
# What was the battery's designed full charge capacity?
DESIGN=$(cat "/sys/class/power_supply/BAT0/charge_full_design")


#    current capacity
# ────────────────────── × 100 = health
#    original capacity

HEALTH=$(echo "$FULL / $DESIGN * 100")

#   original capacity - current capacity
# ─────────────────────────────────────── × 100 = wear
#             original capacity

WEAR=$(echo "(1 - $FULL / $DESIGN) * 100")

# !bug: output:
# Bash can't do decimal math by itself
# so the output below shows the formula not percentage

# Displaying the output
echo "Battery health: ${HEALTH}%"
echo "Wear level: ${WEAR}%"

# !bug: solution:
# introduction of dependencies and sending the formulas to bc in 2-dependencies/bc.sh