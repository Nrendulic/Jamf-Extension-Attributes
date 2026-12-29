#!/bin/bash
# Jamf Pro Extension Attribute: identical certificates by SHA-256 fingerprint.
# Scans the System keychain and standard local-user login keychains.
# Read-only. Does not detect different certs with the same Common Name.

hashes=""
scanFailed=0

for keychain in /Library/Keychains/System.keychain /Users/*/Library/Keychains/login.keychain-db; do
    [[ -f "$keychain" ]] || continue
    output=$(/usr/bin/security find-certificate -a -Z "$keychain" 2>/dev/null)
    if [[ $? -ne 0 ]]; then
        scanFailed=1
        continue
    fi
    hashes+=$'\n'$(printf '%s\n' "$output" | /usr/bin/awk '/^SHA-256 hash:/ {print $NF}')
done

duplicateCount=$(printf '%s\n' "$hashes" | /usr/bin/grep -E '^[[:xdigit:]]{64}$' | /usr/bin/sort | /usr/bin/uniq -d | /usr/bin/wc -l | /usr/bin/tr -d '[:space:]')

if (( duplicateCount > 0 )); then
    result="Duplicates:${duplicateCount}"
    (( scanFailed > 0 )) && result="${result} (PartialScan)"
elif (( scanFailed > 0 )); then
    result="ScanIncomplete"
else
    result="NoDuplicates"
fi

printf '<result>%s</result>\n' "$result"
