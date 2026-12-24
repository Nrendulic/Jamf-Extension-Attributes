#!/bin/bash

# Jamf Pro Extension Attribute Script
# Define the file paths to check
filePaths=(
    "/path/to/first/file/or/directory"
    "/path/to/second/file/or/directory"
    "/path/to/third/file/or/directory"
)

# Initialize result
result=""

# Loop through each file path and check if it exists
for filePath in "${filePaths[@]}"; do
    if [[ -e "$filePath" ]]; then
        result+="Path: $filePath - Present\n"
    else
        result+="Path: $filePath - Not Present\n"
    fi
done

# Output result in Jamf-friendly format
echo "<result>${result}</result>"
