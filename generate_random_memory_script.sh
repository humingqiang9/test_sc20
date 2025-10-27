#!/bin/bash

# Generate a random filename with .sh extension
random_filename="memory_check_$(date +%s)_$$.sh"

# Create the memory checking script content
cat > "$random_filename" << 'EOF'
#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Information:"
    echo "========================"
    free -h
    echo ""
    
    echo "Detailed Memory Information:"
    echo "============================"
    cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached)"
    echo ""
    
    echo "Memory Usage Percentage:"
    echo "========================"
    mem_percentage=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
    echo "Overall Memory Usage: $mem_percentage"
}

# Call the function
check_memory_usage
EOF

echo "Memory checking script created with random name: $random_filename"
echo "To execute the script, run: bash $random_filename"