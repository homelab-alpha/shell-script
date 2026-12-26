#!/bin/bash

# Filename: gpg_keygen_script.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-26T10:55:00+00:00
# Version: 1.0.3

# Description: This script generates a GPG key pair for secure communication.
# It checks for required software, generates the key pair, and logs the actions.
# The script also provides options for verbose output and specifying the GPG directory.

# Usage: ./gpg_keygen_script.sh [-v] [-d /path/to/gpg_directory]

# Options:
#   -v, --verbose    Enable verbose mode
#   -d, --directory  Specify the path to the GPG directory (default is
#                    $GNUPGHOME, or $HOME/.gnupg when that is not set)

# Examples:
# Generate key pair:
# $ ./gpg_keygen_script.sh
# Verbose mode:
# $ ./gpg_keygen_script.sh -v
# Specify GPG directory:
# $ ./gpg_keygen_script.sh -d /path/to/gpg_directory

# Notes:
# - Requires GPG. Without it, the script stops with an error message.
# - The key pair is stored in the GPG directory. GPG only looks in another
#   directory than the default when you name it: gpg --homedir <directory>
# - The script stops when the GPG directory already has a keyring
#   (pubring.kbx), so an existing key is never replaced.
# - The actions and errors are logged to gpg_keygen_script.log in the GPG
#   directory.

# Functions:

# Function to print text in cyan color
print_cyan() {
  if [[ -n "${NO_COLOR:-}" ]]; then
    echo -e "$1"
  else
    echo -e "\e[36m$1\e[0m"
  fi
}

# Function to print section headers
print_section_header() {
  echo ""
  echo ""
  echo -e "$(print_cyan "=== $1 ===")"
}

# Function for displaying verbose information
display_verbose_info() {
  if [ "$verbose" == "true" ]; then
    print_section_header "GPG Key:"
    gpg --list-keys --keyid-format LONG
  fi
}

# Function for logging actions and errors to a single log file
log_message() {
  local timestamp
  timestamp=$(date +"%Y-%m-%d %H:%M:%S")
  local message="$1"

  echo "${timestamp} - ${message}" | tee -a "$log_file" >&2
}

# Function to log an interrupt (Ctrl+C) and stop the script
trap_handler() {
  echo ""
  log_message "Script execution interrupted."
  echo "=== end of the log ===" >>"$log_file"
  exit 1
}

# Function for displaying usage instructions
display_usage() {
  echo "Usage: $0 [-v] [-d /path/to/gpg_directory]"
  echo "Options:"
  echo "  -v, --verbose    Enable verbose mode"
  echo "  -d, --directory  Specify the path to the GPG directory (default is \$GNUPGHOME or \$HOME/.gnupg)"
  exit 1
}

# Function for checking required software and informing the user if not present
check_required_software() {
  if ! command -v "gpg" >/dev/null 2>&1; then
    log_message "Error: GPG is not installed. Please install GPG before running this script."
    exit 1
  else
    log_message "GPG is installed."
  fi
}

# Function for generating the GPG key pair
generate_key_pair() {
  log_message "Generating new GPG key pair..."
  print_section_header "Generating new GPG key pair"
  log_message "Executing command: gpg --full-generate-key"
  gpg --full-generate-key
}

# Function to stop when the GPG directory already has a keyring
check_key_file_existence() {
  if [ -f "$gpg_dir/pubring.kbx" ]; then
    log_message "The GPG key pair already exists."
    log_message "=== end of the log ==="
    echo "$(print_cyan "Error:") The GPG key pair already exists."
    exit 1
  fi
}

# Function for processing command line options
parse_command_line_options() {
  while [[ $# -gt 0 ]]; do
    case "$1" in
    -v | --verbose)
      verbose=true
      shift
      ;;
    -d | --directory)
      if [ -z "${2:-}" ]; then
        display_usage
      fi
      gpg_dir="$2"
      shift 2
      ;;
    *)
      display_usage
      ;;
    esac
  done
}

# Trap signals (interrupts)
trap trap_handler SIGINT SIGTERM

# Main Program:

# Default values
gpg_dir="${GNUPGHOME:-$HOME/.gnupg}"
verbose=false

# Parse command line options
parse_command_line_options "$@"

# Create the GPG directory when it does not exist. GPG wants it to be private.
if [ ! -d "$gpg_dir" ]; then
  if ! mkdir -p "$gpg_dir" || ! chmod 700 "$gpg_dir"; then
    echo "Error: Unable to create the GPG directory: $gpg_dir" >&2
    exit 1
  fi
fi

# GPG reads its directory from GNUPGHOME
gpg_dir="$(cd "$gpg_dir" && pwd)" || exit 1
export GNUPGHOME="$gpg_dir"

# Start logging
log_file="$gpg_dir/gpg_keygen_script.log"
echo "" >>"$log_file" # An empty line between runs in the log
log_message "=== beginning of the log ==="
log_message "Script execution started"
log_message "GPG directory: $gpg_dir"

# Check if required software is installed
check_required_software

# Check if the GPG key pair already exists
check_key_file_existence

# Generate GPG key pair
generate_key_pair

# Display verbose information
display_verbose_info

# Logging completion
log_message "Script execution completed."
log_message "=== end of the log ==="
