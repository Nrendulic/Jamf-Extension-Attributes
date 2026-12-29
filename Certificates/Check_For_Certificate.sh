#!/bin/bash

result=$(sudo security find-certificate -c "CommonName" -a -Z)

if [[ -n "$result" ]]; then
    echo "<result>$result</result>"
else
    echo "<result>Certificate not found</result>"
fi

