#!/bin/bash

# Filename: clearcache.sh
# Author: GJS (homelab-alpha)
# Date: 2024-05-18T12:08:45+02:00
# Version: 1.0

# Description: This script writes the file system buffers to disk (sync) and
# then drops the clean page cache (echo 1 > /proc/sys/vm/drop_caches).

# Usage: sudo ./clearcache.sh

# Example:
# Open the crontab of root with "sudo crontab -e" and add a line such as:
#
#   10 7-23/3 * * * /bin/bash /path/to/clearcache.sh
#
# This runs the script at minute 10 of every third hour from 07:00 to 23:00
# (07:10, 10:10, 13:10, 16:10, 19:10, and 22:10).
#
# The five time fields are: minute (0-59), hour (0-23), day of the month
# (1-31), month (1-12 or jan-dec), and day of the week (0-7, where 0 and 7 are
# Sunday, or sun-sat). The system crontab /etc/crontab has a user name field
# after the time fields; a crontab made with "crontab -e" does not.

# Path to log directory and file
log_dir="$HOME/.bash_script"
log_file="$log_dir/clearcache_cron.log"

# Function to log messages to a file
log_message() {
  local log_timestamp
  log_timestamp=$(date +"%Y-%m-%d %T")
  echo "[$log_timestamp] $1" >>"$log_file"
}

# Start logging
echo "" >>"$log_file"
log_message "=== beginning of the log ==="
log_message "INFO: Script execution started."

# Check if the script is run as root or with sudo
if [ "$EUID" -ne 0 ]; then
  log_message "ERROR: This script must be run as root or with sudo."
  log_message "=== end of the log ==="
  exit 1
fi

# Create log directory if it does not exist
if [ ! -d "$log_dir" ]; then
  mkdir -p "$log_dir" || {
    log_message "ERROR: Unable to create log directory: $log_dir"
    log_message "=== end of the log ==="
    exit 1
  }
  log_message "INFO: Log directory created: $log_dir"
fi

# Check if log file exists, if not, create it
if [ ! -f "$log_file" ]; then
  touch "$log_file" || {
    log_message "ERROR: Unable to create log file: $log_file"
    log_message "=== end of the log ==="
    exit 1
  }
  log_message "INFO: Log file created: $log_file"
fi

# Synchronize the file system
sync

# 1 drops the page cache only. 2 would drop dentries and inodes, 3 both.
if [ -e /proc/sys/vm/drop_caches ]; then
  echo 1 >/proc/sys/vm/drop_caches
  log_message "INFO: File system caches have been cleared."
else
  log_message "ERROR: File /proc/sys/vm/drop_caches does not exist. Cache clearing failed."
  log_message "=== end of the log ==="
  exit 1
fi

# Log success message
log_message "INFO: Script execution completed successfully."
log_message "=== end of the log ==="

