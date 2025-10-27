#!/bin/bash

# Script to create a backup of a file
# Usage: ./backup_script.sh <filename>

if [ $# -eq 0 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

filename="$1"

if [ ! -f "$filename" ]; then
    echo "Error: File '$filename' does not exist."
    exit 1
fi

# Create backup with .bak extension
backup_name="${filename}.bak"

cp "$filename" "$backup_name"

if [ $? -eq 0 ]; then
    echo "Backup created: $backup_name"
else
    echo "Error creating backup of '$filename'"
    exit 1
fi