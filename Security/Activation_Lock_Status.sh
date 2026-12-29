#!/bin/bash

# Check if Activation Lock is enabled
if [[ $(profiles status -type enrollment) =~ "Activation Lock: Yes" ]]; then
    echo "<result>Enabled</result>"
else
    echo "<result>Disabled</result>"
fi