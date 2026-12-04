#!/bin/bash

# Filename: cronjob_template.sh
# Author: GJS (homelab-alpha)
# Date: 2026-10-28T12:10:35+01:00
# Version: 1.0.2

# Description: This script is a template for a cron job. It runs the work of
# the job (add it where the script says so) and then sends a ping to an Uptime
# Kuma push monitor, so the monitor shows that the job ran.

# Usage: sudo ./cronjob_template.sh [-v|--verbose] [-d|--debug]
#
# Options:
#  -v, --verbose  Write the steps of the ping to the log.
#  -d, --debug    Also write the responses of the server to the log.

# Notes:
# - Fill in monitoring_server_url (the push URL of the monitor) and cert_name
#   (the file name of your CA certificate) below.
# - The script needs curl and root privileges (sudo).
# - The log is $HOME/.bash-script/cronjob_template_cron.log.

# Example:
# Open the crontab of root with "sudo crontab -e" and add a line such as:
#
#   10 7-23/3 * * * /bin/bash /path/to/cronjob_template.sh
#
# This runs the script at minute 10 of every third hour from 07:00 to 23:00
# (07:10, 10:10, 13:10, 16:10, 19:10, and 22:10).
#
# The five time fields are: minute (0-59), hour (0-23), day of the month
# (1-31), month (1-12 or jan-dec), and day of the week (0-7, where 0 and 7 are
# Sunday, or sun-sat). The system crontab /etc/crontab has a user name field
# after the time fields; a crontab made with "crontab -e" does not.

# Function to log messages to a file
log_message() {
  local log_timestamp
  log_timestamp=$(date +"%Y-%m-%d %T")
  echo "[$log_timestamp] $1" >>"$log_file"
}

# Function to log verbose messages
log_verbose() {
  if [ "$verbose" == "true" ]; then
    log_message "$1"
  fi
}

# Function to log debug messages
log_debug() {
  if [ "$debug" == "true" ]; then
    log_message "DEBUG: $1"
  fi
}

# Function to log warnings
log_warning() {
  log_message "WARNING: $1"
}

# Function to send the ping to the Uptime Kuma push monitor. The first try uses
# the system CA store; when that fails, the script tries again with your own CA
# certificate. Uptime Kuma answers {"ok":true} on success.
send_ping_to_monitor_server() {
  log_verbose "Sending ping to monitoring server..."
  local url_with_params="$monitoring_server_url"
  local response_no_cert
  local response_with_cert
  if command -v curl &>/dev/null; then
    response_no_cert=$(curl -sS "$url_with_params")

    if [[ "$response_no_cert" == *"\"ok\":true"* ]]; then
      log_verbose "Monitoring server ping sent successfully without Self-signed certificate."
    else
      log_verbose "Sending ping with Self-signed certificate as the first attempt failed..."
      response_with_cert=$(curl -sS --cacert "$cert_file" "$url_with_params")
      if [[ "$response_with_cert" == *"\"ok\":true"* ]]; then
        log_verbose "Monitoring server ping sent successfully with Self-signed certificate."
      else
        log_warning "Monitoring server did not respond as expected (with Self-signed certificate). Response: $response_with_cert"
      fi
    fi

    # Log the responses if they are not empty
    if [ -n "$response_no_cert" ]; then
      log_debug "Response from server (without Self-signed certificate): $response_no_cert"
    fi

    if [ -n "$response_with_cert" ]; then
      log_debug "Response from server (with Self-signed certificate): $response_with_cert"
    fi
  else
    log_message "ERROR: 'curl' command not found. Install 'curl' to send a ping to the monitoring server."
  fi
}

# Main Program:

# Parse command line options
verbose="false"
debug="false"
while [[ $# -gt 0 ]]; do
  key="$1"
  case $key in
  -v | --verbose)
    verbose="true"
    shift
    ;;
  -d | --debug)
    debug="true"
    shift
    ;;
  *)
    shift
    ;;
  esac
done

# Path to log directory and file
log_dir="$HOME/.bash-script"
log_file="$log_dir/cronjob_template_cron.log"

# Push URL of the Uptime Kuma monitor, with its parameters
monitoring_server_url="<insert_url>"

# File name of the CA certificate that signed the certificate of the server
cert_name="<insert_cert.crt>"

# Path of that CA certificate, found below. Do not set it here.
cert_file=""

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

# The CA certificate is in the store of Debian and Ubuntu, or of Fedora and RHEL
if [ -f /usr/local/share/ca-certificates/$cert_name ]; then
  cert_file="/usr/local/share/ca-certificates/$cert_name"
elif [ -f /etc/pki/ca-trust/source/anchors/$cert_name ]; then
  cert_file="/etc/pki/ca-trust/source/anchors/$cert_name"
else
  log_message "ERROR: Certificate file not found for this operating system."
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

# ── Add the work of the cron job here ─────────────────────────────────────────

# Send ping to monitoring server
send_ping_to_monitor_server

# Log success message
log_message "INFO: Script execution completed successfully."
log_message "=== end of the log ==="

# End of script
