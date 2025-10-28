#!/bin/bash

# Generate a random filename with .sh extension
random_filename="memory_check_$(openssl rand -hex 8).sh"

# Content of the memory check script
memory_script_content="#!/bin/bash

# Script to check system memory usage
echo \"Memory Usage Information:\"
echo \"=========================\"
free -h
echo \"\"
echo \"Detailed Memory Information:\"
echo \"----------------------------\"
cat /proc/meminfo
echo \"\"
echo \"Memory usage by processes (top 10):\" 
echo \"----------------------------------\"
ps aux --sort=-%mem | head -11"

# Write the content to the randomly named file
echo "$memory_script_content" > "$random_filename"

# Make the file executable
chmod +x "$random_filename"

echo "Memory check script created with random name: $random_filename"