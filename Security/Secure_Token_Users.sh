#!/bin/bash

# Get a list of all local user accounts with a real home directory (excludes system users)
userList=$(dscl . list /Users NFSHomeDirectory | awk '$2 ~ /^\/Users\//' | awk '{print $1}')

hasToken="No Secure Token"

for user in $userList; do
    tokenStatus=$(sysadminctl -secureTokenStatus "$user" 2>&1)
    if [[ "$tokenStatus" == *"ENABLED"* ]]; then
        hasToken="Has Secure Token"
        break
    fi
done

echo "<result>$hasToken</result>"
