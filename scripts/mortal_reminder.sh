#!/bin/bash
# Get current day and year
current_day=$(date +%j)
year=$(date +%Y)
# Determine if leap year
if (( (year % 4 == 0 && year % 100 != 0) || (year % 400 == 0) )); then
    days_in_year=366
else
    days_in_year=365
fi
# Calculate days left
days_left=$((days_in_year - current_day))

# Output with polybar formatting tags
echo "%{F#d3869b}$days_left days %{F-}left in $year"
