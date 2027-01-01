#!/bin/bash
set -eu

# Function 1: System information & hostname
sys_info() {
    echo "Hostname : $(hostname)"
    echo "Kernel   : $(uname -r)"
    echo "OS       : $(grep -E '^(NAME|VERSION)=' /etc/os-release)"
}

# Function 2: System uptime
show_uptime() {
    uptime
}

# Function 3: Disk usage - Top 5
disk_usage() {
    {
        df -hP | head -1
        df -hP | tail -n +2 | sort -k5,5nr | head -5
    }
}

# Function 4: Memory usage
memory() {
    free -h
}

# Function 5: High CPU-consuming processes
cpu_processes() {
    ps aux --sort=-%cpu | head -6
}

# Main function
main() {
    echo "===== SYSTEM INFORMATION ====="
    sys_info

    echo ""
    echo "===== UPTIME ====="
    show_uptime

    echo ""
    echo "===== DISK USAGE ====="
    disk_usage

    echo ""
    echo "===== MEMORY USAGE ====="
    memory

    echo ""
    echo "===== HIGH CPU-CONSUMING PROCESSES ====="
    cpu_processes
}

# Execute main function
main

# Uncomment the following line to intentionally fail the script for CI testing
# exit 1