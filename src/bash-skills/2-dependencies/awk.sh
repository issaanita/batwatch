#!/bin/bash

# awk.sh
# Notes
# Skill #2: Dependencies
# Alternative dependency: awk

# awk is a text-processing tool
# awk can also perform calculations like bc

# awk test:
awk 'BEGIN { print 10 + 5 }'
awk 'BEGIN { print 10 / 3 }'

# this last bc test outputs result with all awk decimal places

# limit the result to 2 decimal places
awk 'BEGIN { printf "%.2f\n", 10 / 3 }'


# Battery health

BASE="/sys/class/power_supply/BAT0"

# What's the battery's current full-charge capacity?
FULL=$(cat "$BASE/charge_full")

# What was the battery's original designed capacity?
DESIGN=$(cat "$BASE/charge_full_design")


#    current capacity
# ────────────────────── × 100 = health
#    original capacity

HEALTH=$(awk "BEGIN { printf \"%.2f\", $FULL / $DESIGN * 100 }")

#   original capacity - current capacity
# ─────────────────────────────────────── × 100 = wear
#             original capacity

WEAR=$(awk "BEGIN { printf \"%.2f\", (1 - $FULL / $DESIGN) * 100 }")


echo "Battery health: ${HEALTH}%"
echo "Wear level: ${WEAR}%"

## !docs: bc and awk comparision:

# awk keeps full precision while it calculates and only rounds when printing
# bc's scale=2 cuts every division to 2 decimals unless the formula is carefully reordered

# awk is installed on almost every Linux system
# bc is missing on some minimal installs

# awk formats the result itself with printf
# bc needs echo and a pipe

# !docs: result: bc is dropped in favor of using awk in calculations