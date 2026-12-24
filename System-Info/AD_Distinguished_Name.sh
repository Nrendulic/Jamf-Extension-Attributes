#!/bin/bash

# This script queries the distinguished name of the computer from Active Directory

# Ensure the machine is bound to AD
adCheck=$(dsconfigad -show)
if [[ "$adCheck" == "" ]]; then
    echo "<result>Not Bound to AD</result>"
    exit 0
fi

# Get the Computer's Active Directory Distinguished Name
distinguishedName=$(dscl "/Active Directory/DOMAIN/All Domains" -read /Computers/$(hostname -s) dsAttrTypeNative:distinguishedName | sed -n '2p' | cut -d ' ' -f 2-)

if [ -z "$distinguishedName" ]; then
    echo "<result>Unable to retrieve DN</result>"
else
    echo "<result>$distinguishedName</result>"
fi

exit 0
