#!/bin/bash
result=$(log show --style compact --predicate '(process CONTAINS "mdmclient")' --last 1d | grep "Unable to create MDM identity")
if [[ $result == '' ]]
then
echo "MDM is communicating"
else
echo "MDM is broken"
fi

echo "<result>$result</result>"