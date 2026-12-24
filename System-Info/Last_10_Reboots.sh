#!/bin/bash

# Set the number of reboots to display
rebootCount=10

# Get the reboot history
rebootHistory=$(last reboot | grep -v wtmp | head -n $rebootCount)

# Convert the history to a Jamf Pro-compatible format
output=""
while read -r line; do
    date=$(echo "$line" | awk '{print $5" "$6" "$7}')
    output="$output<reboot>$date</reboot>"
done <<< "$rebootHistory"

# Output the results
echo "<result>$output</result>"