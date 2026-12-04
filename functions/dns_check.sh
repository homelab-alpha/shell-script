#!/bin/bash

# Filename: dns_check.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-04T08:41:06+01:00
# Version: 1.0.1

# Description: This script provides the function dns-checker, which checks
# the availability of your DNS servers and the internet connection, to help
# diagnose network issues.

# Usage: source this file, then run: dns-checker
#
# Notes:
# - Replace "Enter your own DNS server IP address here" with the IP addresses
#   of your primary and secondary DNS server before you use the function.

# Function to check network connectivity and DNS server availability
function dns-checker() {
  green="\e[32m"
  red="\e[31m"
  end="\e[0m"
  stamp="$(date +'[%b %d, %Y - %H%M%S]')" # Timestamp for the log messages

  # Respect NO_COLOR (https://no-color.org)
  if [[ -n "${NO_COLOR:-}" ]]; then
    green=""
    red=""
    end=""
  fi

  # Function to log messages with timestamp
  function log_message() {
    local message="$1"
    echo -e "$stamp $message"
  }

  # Function to check ping to a host
  function check_ping() {
    local host="$1"
    if ping -c 1 "$host" >/dev/null; then
      return 0
    else
      return 1
    fi
  }

  # Try the primary DNS server first, and the secondary one only when the
  # primary does not answer.
  log_message "Checking primary DNS server (Enter your own DNS server IP address here)"
  if check_ping "Enter your own DNS server IP address here"; then
    log_message "Primary DNS server is ${green}UP${end} and running."
  else
    log_message "Primary DNS server seems to be ${red}DOWN${end}"
    log_message "Checking secondary DNS server (Enter your own DNS server IP address here)"
    if check_ping "Enter your own DNS server IP address here"; then
      log_message "Secondary DNS server is ${green}UP${end} and running."
    else
      log_message "Secondary DNS server seems to be ${red}DOWN${end}"
    fi
  fi

  # Check the internet connection. When it fails, ping two public DNS servers
  # (Quad9) to tell a DNS failure from a network failure.
  log_message "Checking internet connectivity (ping google.com)"
  if check_ping "google.com"; then
    log_message "Network is ${green}UP${end} and running."
  else
    log_message "The network seems to be ${red}DOWN${end}"
    log_message "Checking external DNS servers..."
    if check_ping "9.9.9.9"; then
      log_message "Ping to 9.9.9.9 works, we have a DNS failure."
    else
      log_message "Ping to 9.9.9.9 failed, now pinging 149.112.112.112"
      if check_ping "149.112.112.112"; then
        log_message "Ping to 149.112.112.112 works, we have a DNS failure."
      else
        log_message "Ping to 149.112.112.112 also failed, the network has an issue!"
        ifconfig >>"DNS_failure_interface_${stamp}.txt"
      fi
    fi
  fi
}
