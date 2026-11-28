#!/bin/bash

# bc.sh
# Notes
# Skill #2: Dependencies
# Dependency: bc

# We need a calculator in bash
# bc is a command-line calculator

# bc test:
echo "10 + 5" | bc
echo "10 / 3" | bc

# this last bc test outputs 3 only because bc truncates the division

# use scale to tell bc how many decimal places to keep
echo "scale=2; 10 / 3" | bc


# Battery health

BASE="/sys/class/power_supply/BAT0"

# What's the battery's current full-charge capacity?
FULL=$(cat "$BASE/charge_full")

# What was the battery's original designed capacity?
DESIGN=$(cat "$BASE/charge_full_design")


#    current capacity
# ────────────────────── × 100 = health
#    original capacity

HEALTH=$(echo "scale=2; $FULL / $DESIGN * 100" | bc)

#   original capacity - current capacity
# ─────────────────────────────────────── × 100 = wear
#             original capacity

WEAR=$(echo "scale=2; (1 - $FULL / $DESIGN) * 100" | bc)


echo "Battery health: ${HEALTH}%"
echo "Wear level: ${WEAR}%"