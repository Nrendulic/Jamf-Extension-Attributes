#!/bin/bash

certName="yourCertificateName"  # Replace this with your certificate name
expirationThreshold=30

# Find the certificate in the keychain and get its expiration date
certExpirationDate=$(security find-certificate -c "$certName" -p /Library/Keychains/System.keychain 2>/dev/null | \
    openssl x509 -noout -enddate | cut -d'=' -f2)

# Check if the certificate was found
if [[ -z "$certExpirationDate" ]]; then
    echo "<result>Certificate not found</result>"
    exit 0
fi

# Convert the expiration date to a format for comparison
expirationDateEpoch=$(date -j -f "%b %d %T %Y %Z" "$certExpirationDate" "+%s")
currentDateEpoch=$(date "+%s")
thresholdDateEpoch=$(date -v+${expirationThreshold}d "+%s")

# Compare the expiration date with the threshold
if [[ $expirationDateEpoch -le $thresholdDateEpoch ]]; then
    echo "<result>Certificate '$certName' is expiring on $certExpirationDate</result>"
else
    echo "<result>Certificate '$certName' is not expiring within the next $expirationThreshold days</result>"
fi
