#!/bin/bash

# Check disk usage and alert if over 80%

# Get disk usage percentage (remove % sign and keep only the number)
usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is ${usage}% which is over 80%!"
    # You could add additional alert mechanisms here, such as:
    # - Sending an email
    # - Writing to a log file
    # - Sending a notification
else
    echo "Disk usage is ${usage}%, which is under the 80% threshold."
fi