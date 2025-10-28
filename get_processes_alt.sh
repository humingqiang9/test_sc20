#!/bin/bash

# Script to get list of processes and save to a file with random name

# Get the list of processes
processes=$(ps aux)

# Generate a random filename
random_name=$(openssl rand -hex 8).txt

# Save the processes list to the file
echo "$processes" > "$random_name"

echo "Process list saved to $random_name"