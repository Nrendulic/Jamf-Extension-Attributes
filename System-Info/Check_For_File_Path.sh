#!/bin/bash

# Jamf Pro Extension Attribute Script
# Define the file paths to check
FILE_PATHS=(
    "/path/to/first/file/or/directory"
    "/path/to/second/file/or/directory"
    "/path/to/third/file/or/directory"
)

# Initialize result
RESULT=""

# Loop through each file path and check if it exists
for FILE_PATH in "${FILE_PATHS[@]}"; do
    if [[ -e "$FILE_PATH" ]]; then
        RESULT+="Path: $FILE_PATH - Present\n"
    else
        RESULT+="Path: $FILE_PATH - Not Present\n"
    fi
done

# Output result in Jamf-friendly format
echo "<result>${RESULT}</result>"
