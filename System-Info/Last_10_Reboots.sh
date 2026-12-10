#!/bin/bash

# Set the number of reboots to display
reboot_count=10

# Get the reboot history
reboot_history=$(last reboot | grep -v wtmp | head -n $reboot_count)

# Convert the history to a Jamf Pro-compatible format
output=""
while read -r line; do
    date=$(echo "$line" | awk '{print $5" "$6" "$7}')
    output="$output<reboot>$date</reboot>"
done <<< "$reboot_history"

# Output the results
echo "<result>$output</result>"