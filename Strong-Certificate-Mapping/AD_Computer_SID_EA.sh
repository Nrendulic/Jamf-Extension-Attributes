#!/bin/bash

## read the first line from the hidden file as created when the script successfully completes

if  [[ -f /Users/Shared/.SMBSID ]]; 
then
	smbSid=`head -n 1 /Users/Shared/.SMBSID`
	echo "<result>$smbSid</result>"
else
	echo "<result>No AD-Computer found</result>"
fi