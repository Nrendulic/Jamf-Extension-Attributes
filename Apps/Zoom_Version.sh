#!/bin/bash

zoomVersion=$(/usr/bin/defaults read /Applications/zoom.us.app/Contents/Info.plist CFBundleShortVersionString 2>/dev/null)

if [[ -n "$zoomVersion" ]]; then
  echo "<result>$zoomVersion</result>"
else
  echo "<result>Zoom is not installed</result>"
fi