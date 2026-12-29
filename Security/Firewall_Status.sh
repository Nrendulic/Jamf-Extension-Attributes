#!/bin/bash

# Get the Application Firewall status
firewallStatus=$(defaults read /Library/Preferences/com.apple.alf globalstate 2>/dev/null)

# Interpret the status:
# 0 = Off, 1 = On (but block all incoming connections is off), 2 = On with block all enabled
case "$firewallStatus" in
  0)
    echo "<result>Disabled</result>"
    ;;
  1)
    echo "<result>Enabled</result>"
    ;;
  2)
    echo "<result>Enabled (Block All Incoming)</result>"
    ;;
  *)
    echo "<result>Unknown</result>"
    ;;
esac
