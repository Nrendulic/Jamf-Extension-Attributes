#!/bin/bash

## This is an internal host record that is pingable to check that the device is on the internal network or able to reach internal resources such as your Active Directory Controller
host="yourInternalHost"

## This is your KERBEROS REALM or Domain Name which will show in Active Director binding
domainName="yourDomain"

## Check to see if connection to the internal host is possible
ping -c1 "$host" &> /dev/null
if [ $? -eq 0 ]; then
	# Connection to Internal host is possible
	Echo "Connected to Company Network Network"
	check4ADtmp=`dsconfigad -show | grep "Active Directory Domain" | sed 's/Active Directory Domain//'  | sed 's/=//'`
	check4AD=${check4ADtmp//[[:space:]]/}
	echo "Found AD: "$check4AD
	check4ADaccttmp=`dsconfigad -show | grep "Computer Account" | sed 's/Computer Account//' | sed 's/=//'`
	check4ADacct=${check4ADaccttmp//[[:space:]]/}
	
	## Reading the computer infomation from DSCL to get the computer SID
	smbSid=`dscl "/Active Directory/$domainName/All Domains" -read /Computers/$check4ADacct SMBSID | awk 'BEGIN {FS=": "} {print $2}'`
	echo "Found AD-Account: "$check4ADacct $smbSid
	
	## Creating a hidden file to record the Computer SID information
	touch /Users/Shared/.SMBSID
	## Writing the Computer SID to the 
	echo $smbSid > /Users/Shared/.SMBSID
	
else
	# connection is DOWN
	Echo "Connected to External Network"
fi