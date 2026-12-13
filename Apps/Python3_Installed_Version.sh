# Determine installed version of our GPS installed Python3

if [ -f "/opt/homebrew/bin/Python3" ]; then
    result=$(/opt/homebrew/bin/Python3 --version 2>&1 | awk '{ print $2 }')
else
	result="Not Installed"
fi

echo "<result>$result</result>"