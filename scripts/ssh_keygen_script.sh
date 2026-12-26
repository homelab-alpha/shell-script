#!/bin/bash

# Filename: ssh_keygen_script.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-26T09:21:00+00:00
# Version: 1.0.3

# Description: This script generates an SSH key pair (ed25519 or RSA) for a
# server and converts the private key to the PuTTY format (.ppk) with puttygen.
# It asks for the server name, the file name, and the key type. The keys are
# named id_<type>_<file name> in the SSH directory, and the actions and errors
# are logged to ssh_keygen_script.log in that directory.

# Usage: ./ssh_keygen_script.sh [-v] [-d /path/to/ssh_directory]
# Options:
#   -v, --verbose    Enable verbose mode to display detailed information during execution.
#   -d, --directory  Specify the path to the SSH directory. The default directory is $HOME/.ssh.

# Examples:
# 1. Generate and convert an SSH key pair:
#    ./ssh_keygen_script.sh

# 2. Generate and convert an SSH key pair with verbose output:
#    ./ssh_keygen_script.sh -v

# 3. Generate and convert an SSH key pair with a custom SSH directory:
#    ./ssh_keygen_script.sh -d /custom/path/to/ssh_directory

# Notes:
# - If the script encounters any errors during key generation or conversion,
#   it will exit with a non-zero status.
# - The script stops when a key with the same file name exists, so a key is
#   never overwritten.
# - Verbose mode provides additional information about the key pair generation
#   and conversion process: the content of the generated public key and the path
#   of the converted key. The converted key holds the private key, so its
#   content is never shown.

# Default values
ssh_dir="$HOME/.ssh"                      # Default SSH directory
file_extension="ppk"                      # Default file extension for converted keys
log_file="$ssh_dir/ssh_keygen_script.log" # Log file path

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
  local key_type="$1"
  local key_file="$2"
  local extension="$3"

  if [ "$verbose" == "true" ]; then
    print_cyan "${key_type} public key:"
    cat "${key_file}.pub"
    print_cyan "Converted ${key_type} key (holds the private key, keep it secret):"
    echo "${key_file}.${extension}"
  fi
}

# Function for logging actions and errors to a single log file
log_message() {
  local timestamp
  timestamp=$(date +"%Y-%m-%d %H:%M:%S")

  echo "${timestamp} - ${1}" >>"$log_file" 2>&1
}

# Start logging
echo "" >>"$log_file"
log_message "=== beginning of the log ==="
log_message "Script execution started"

# Function for displaying usage instructions
display_usage() {
  echo "Usage: $0 [-v] [-d /path/to/ssh_directory]"
  echo "Options:"
  echo "  -v, --verbose    Enable verbose mode"
  echo "  -d, --directory  Specify the path to the SSH directory (default is \$HOME/.ssh)"
  exit 1
}

# Function for checking required software and informing the user if not present
check_required_software() {
  local software_list=("ssh-keygen" "puttygen")
  local missing_software=()

  for software in "${software_list[@]}"; do
    if ! command -v "$software" >/dev/null 2>&1; then
      missing_software+=("$software")
    fi
  done

  if [ ${#missing_software[@]} -eq 0 ]; then
    log_message "All required software is installed."
  else
    log_message "Error: The following required software is not installed: ${missing_software[*]}"
    log_message "Please install the missing software manually."
    exit 1
  fi
}

# Function for trapping signals (interrupts)
trap_handler() {
  echo ""
  log_message "Script execution interrupted. Cleaning up..."
  echo "=== end of the log ===" >>"$log_file"
  exit 1
}

# Function for generating key pair
generate_key_pair() {
  local key_type="$1"  # Key type (e.g., "ed25519" or "rsa")
  local file_name="$2"

  log_message "Generating new ${key_type} SSH key pair for server: ${server}, filename: ${file_name}"
  print_section_header "Generating new ${key_type} SSH key pair"
  if ssh-keygen -a 100 -C "${server}" -f "${ssh_dir}/id_${key_type}_${file_name}" -t "${key_type}" >>"$log_file" 2>&1; then
    log_message "Successfully generated ${key_type} SSH key pair for filename: ${file_name}"
  else
    log_message "Failed to generate ${key_type} SSH key pair for filename: ${file_name}"
    log_message "=== end of the log ==="
    exit 1
  fi
}

# Function for converting key pair
convert_key_pair() {
  local key_type="$1"  # Key type (e.g., "ed25519" or "rsa")
  local file_name="$2"

  log_message "Convert ${key_type} SSH key pair to ${file_name}.${file_extension}"
  print_section_header "Convert ${key_type} SSH key pair to ${file_name}.${file_extension}"
  if puttygen "${ssh_dir}/id_${key_type}_${file_name}" -o "${ssh_dir}/id_${key_type}_${file_name}.${file_extension}" >>"$log_file" 2>&1; then
    log_message "Successfully converted ${key_type} SSH key pair for filename: ${file_name}"
  else
    log_message "Failed to convert ${key_type} SSH key pair for filename: ${file_name}"
    log_message "=== end of the log ==="
    exit 1
  fi
}

# Function for checking key file existence
check_key_file_existence() {
  local key_type="$1"  # Key type (e.g., "ed25519" or "rsa")
  local file_name="$2"

  if [ -f "${ssh_dir}/id_${key_type}_${file_name}" ]; then
    log_message "The ${key_type} SSH key pair already exists for filename: ${file_name}"
    log_message "=== end of the log ==="
    echo "$(print_cyan "Error:") The ${key_type} SSH key pair already exists for filename: ${file_name}"
    exit 1
  fi
}

# Function for choosing key type
choose_key_type() {
  echo ""
  print_cyan "Choose the SSH key type:"
  PS3="Enter your choice (1 for ed25519, 2 for RSA): "
  options=("ed25519" "RSA")
  select KEY_TYPE in "${options[@]}"; do
    case $KEY_TYPE in
    "ed25519")
      check_key_file_existence "ed25519" "${file_name}"
      generate_key_pair "ed25519" "${file_name}"
      convert_key_pair "ed25519" "${file_name}"
      display_verbose_info "ed25519" "${ssh_dir}/id_ed25519_${file_name}" "${file_extension}"
      log_message "Ed25519 SSH key pair generated and converted for filename: ${file_name}"
      break
      ;;
    "RSA")
      check_key_file_existence "rsa" "${file_name}"
      generate_key_pair "rsa" "${file_name}"
      convert_key_pair "rsa" "${file_name}"
      display_verbose_info "RSA" "${ssh_dir}/id_rsa_${file_name}" "${file_extension}"
      log_message "RSA SSH key pair generated and converted for filename: ${file_name}"
      break
      ;;
    *)
      echo "Invalid option. Choose 1 for ed25519 or 2 for RSA."
      ;;
    esac
  done
}

# Stop when ssh-keygen or puttygen is missing
check_required_software

# Initialize options
verbose=false

# Parse command line options
while [[ $# -gt 0 ]]; do
  case "$1" in
  -v | --verbose)
    verbose=true
    shift
    ;;
  -d | --directory)
    shift
    ssh_dir="$1"
    shift
    ;;
  *)
    display_usage
    ;;
  esac
done

# Log an interrupt (Ctrl+C) before the script stops
trap trap_handler SIGINT SIGTERM

# Prompt for SSH key pair information
read -r -p "$(print_cyan "Enter the server name: ")" server
read -r -p "$(print_cyan "Enter the filename for the new SSH key pair: ")" file_name

# Check if the specified key file already exists
check_key_file_existence "ed25519" "${file_name}"
check_key_file_existence "rsa" "${file_name}"

# Choose key type and generate/convert key pair
choose_key_type

# Logging completion
log_message "Script execution completed for filename: ${file_name}"
log_message "=== end of the log ==="
