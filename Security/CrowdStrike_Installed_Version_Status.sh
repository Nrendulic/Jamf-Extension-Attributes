#!/bin/bash

# Check if the CrowdStrike Falcon Sensor is installed
if [ -f "/Library/CS/falconctl" ]; then

  # Get the version of the installed Falcon Sensor
  version=$( /Library/CS/falconctl stats agent_info | awk '/version/{print $2}' )

  # Check if the CrowdStrike Falcon Sensor is currently running
  if [ "$( /Library/CS/falconctl stats agent_info | awk '/status/{print $2}' )" = "running" ]; then
    echo "<result>CrowdStrike Falcon Sensor v${version} is installed and currently running.</result>"
  else
    echo "<result>CrowdStrike Falcon Sensor v${version} is installed but not currently running.</result>"
  fi

else
  echo "<result>CrowdStrike Falcon Sensor is not installed.</result>"
fi
