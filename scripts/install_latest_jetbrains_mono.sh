#!/bin/bash

# Filename: install_latest_jetbrains_mono.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-26T09:21:00+00:00
# Version: 1.2.0

# Description: This script fetches the latest version of JetBrains Mono from the
# official GitHub repository, downloads it, verifies its SHA-256 checksum,
# installs it to the system-wide fonts directory, and cleans up the downloaded
# files.

# Usage: sudo ./install_latest_jetbrains_mono.sh

# Define log directory and log file
LOG_DIR="$HOME/.bash-script"
LOG_FILE="$LOG_DIR/install_latest_jetbrains_mono.log"

# Function to log informational messages with timestamp
log() {
  local TIMESTAMP
  TIMESTAMP=$(date +"%b %d, %Y %H:%M:%S")
  echo "$TIMESTAMP [INFO] - $1" | tee -a "$LOG_FILE"
}

# Function to log error messages with timestamp.
log_error() {
  local TIMESTAMP
  TIMESTAMP=$(date +"%b %d, %Y %H:%M:%S")
  echo "$TIMESTAMP [ERROR] - $1" | tee -a "$LOG_FILE"
}

# Function to verify the SHA-256 checksum of a download before it is installed.
# When the checksum is missing or differs, the download is removed.
verify_checksum() {
  local FILE="$1"
  local EXPECTED="$2"

  if [[ ! "$EXPECTED" =~ ^[0-9a-f]{64}$ ]]; then
    log_error "No SHA-256 checksum found for $(basename "$FILE")."
    rm -f "$FILE"
    return 1
  fi

  if ! echo "$EXPECTED  $FILE" | sha256sum --check --status; then
    log_error "The SHA-256 checksum of $(basename "$FILE") does not match the published checksum."
    rm -f "$FILE"
    return 1
  fi

  log "SHA-256 checksum verified: $EXPECTED"
}

log "─────────────────────────────────────────────────"
log "Script execution started."

# Function to check if a command is available in the system.
check_command() {
  command -v "$1" >/dev/null 2>&1 || {
    log_error "$1 is not installed. Please install it using your package manager."
    exit 1
  }
}

# List of required commands for the script to function properly.
commands=("curl" "fc-cache" "unzip" "wget")

# Loop through each required command and verify if it is installed.
for cmd in "${commands[@]}"; do
  log "Checking for required command: $cmd"
  check_command "$cmd"
done

log "Fetching the latest version of JetBrains Mono from GitHub..."
RELEASE_JSON=$(curl -fsSL https://api.github.com/repos/JetBrains/JetBrainsMono/releases/latest)
LATEST_VERSION=$(grep '"tag_name":' <<<"$RELEASE_JSON" | sed -E 's/.*"v([^"]+)".*/\1/')

# If the version is not fetched successfully, exit the script.
if [ -z "$LATEST_VERSION" ]; then
  log_error "Failed to fetch the latest version of JetBrains Mono. Exiting."
  exit 1
fi
log "Latest version of JetBrains Mono: $LATEST_VERSION"

# Set the download URL and directories for storing the font files.
DOWNLOAD_URL="https://github.com/JetBrains/JetBrainsMono/releases/download/v${LATEST_VERSION}/JetBrainsMono-${LATEST_VERSION}.zip"
DOWNLOAD_DIR="$HOME/Downloads"
JETBRAINS_MONO_DIR="/usr/share/fonts/jetbrains-mono"

# GitHub publishes the SHA-256 digest of every release file in the same response
CHECKSUM=$(awk -F'"' -v asset="JetBrainsMono-${LATEST_VERSION}.zip" '
  $2 == "name" { name = $4 }
  $2 == "digest" && name == asset { sub(/^sha256:/, "", $4); print $4; exit }
' <<<"$RELEASE_JSON")

# Version 2.304 is older than these digests (June 2025) and JetBrains publishes no
# checksum for it, so the checksum of that version is fixed here.
if [[ -z "$CHECKSUM" && "$LATEST_VERSION" == "2.304" ]]; then
  CHECKSUM="6f6376c6ed2960ea8a963cd7387ec9d76e3f629125bc33d1fdcd7eb7012f7bbf"
fi

log "Ensuring download directory exists: $DOWNLOAD_DIR"
mkdir -p "$DOWNLOAD_DIR"

log "Downloading JetBrains Mono version ${LATEST_VERSION}..."
echo
if ! wget -v "$DOWNLOAD_URL" -O "$DOWNLOAD_DIR/JetBrainsMono-${LATEST_VERSION}.zip"; then
  log_error "Failed to download JetBrains Mono version ${LATEST_VERSION}. Exiting."
  exit 1
fi
echo
log "Successfully downloaded JetBrains Mono to $DOWNLOAD_DIR."

log "Verifying the SHA-256 checksum..."
if ! verify_checksum "$DOWNLOAD_DIR/JetBrainsMono-${LATEST_VERSION}.zip" "$CHECKSUM"; then
  log_error "JetBrains Mono was not installed. Exiting."
  exit 1
fi

log "Extracting JetBrains Mono zip file..."
unzip "$DOWNLOAD_DIR/JetBrainsMono-${LATEST_VERSION}.zip" -d "$DOWNLOAD_DIR/JetBrainsMono-${LATEST_VERSION}"
echo

log "Ensuring target font directory exists: $JETBRAINS_MONO_DIR"
sudo mkdir -p "$JETBRAINS_MONO_DIR"

log "Removing any previous JetBrains Mono installation..."
sudo rm -rf "$JETBRAINS_MONO_DIR"/*

log "Installing fonts to $JETBRAINS_MONO_DIR..."
sudo mv "$DOWNLOAD_DIR/JetBrainsMono-${LATEST_VERSION}/fonts/"* "$JETBRAINS_MONO_DIR"

# Verify that the font file has been successfully moved. If not, exit the script.
if [ ! -f "$JETBRAINS_MONO_DIR/ttf/JetBrainsMono-Regular.ttf" ]; then
  log_error "Failed to move JetBrains Mono fonts to $JETBRAINS_MONO_DIR. Exiting."
  exit 1
fi
log "Fonts installed successfully."

log "Updating font cache..."
sudo fc-cache -f -v

log "Cleaning up temporary files..."
rm "$DOWNLOAD_DIR/JetBrainsMono-${LATEST_VERSION}.zip"
rm -r "$DOWNLOAD_DIR/JetBrainsMono-${LATEST_VERSION}"

log "Verifying installation..."
if ! fc-list | grep -q "JetBrains Mono"; then
  log_error "JetBrains Mono font not found. Installation may have failed."
  exit 1
fi
log "JetBrains Mono font installed successfully."

log "Script execution completed."
