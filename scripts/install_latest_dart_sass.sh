#!/bin/bash

# Filename: install_latest_dart_sass.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-26T09:21:00+00:00
# Version: 1.2.0

# Description: This script fetches the latest version of Dart Sass from the
# official GitHub repository, downloads it, verifies its SHA-256 checksum,
# installs it to /usr/local/dart-sass, and cleans up the downloaded files.

# Usage: ./install_latest_dart_sass.sh

# Define log directory and log file
LOG_DIR="$HOME/.bash-script"
LOG_FILE="$LOG_DIR/install_latest_dart_sass.log"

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

log "Checking current installed version of Sass (if available)..."
if command -v sass &>/dev/null; then
  log "Sass version: $(sass --version)"
else
  log "Sass is not currently installed."
fi

log "Fetching the latest version of Dart Sass from the GitHub API..."
RELEASE_JSON=$(curl -fsSL https://api.github.com/repos/sass/dart-sass/releases/latest)
LATEST_VERSION=$(grep '"tag_name":' <<<"$RELEASE_JSON" | sed -E 's/.*"([^"]+)".*/\1/')

# Exit if the version could not be fetched
if [ -z "$LATEST_VERSION" ]; then
  log_error "Unable to fetch the latest version of Dart Sass. Exiting."
  exit 1
fi
log "Latest version of Dart Sass: $LATEST_VERSION"

# Construct the download URL based on the latest version
DOWNLOAD_URL="https://github.com/sass/dart-sass/releases/download/${LATEST_VERSION}/dart-sass-${LATEST_VERSION}-linux-x64.tar.gz"
log "Constructed download URL: $DOWNLOAD_URL"

# GitHub publishes the SHA-256 digest of every release file in the same response
CHECKSUM=$(awk -F'"' -v asset="dart-sass-${LATEST_VERSION}-linux-x64.tar.gz" '
  $2 == "name" { name = $4 }
  $2 == "digest" && name == asset { sub(/^sha256:/, "", $4); print $4; exit }
' <<<"$RELEASE_JSON")

# Define the directory where the downloaded file will be saved
DOWNLOAD_DIR="$HOME/Downloads"
log "Download directory: $DOWNLOAD_DIR"

log "Downloading Dart Sass version ${LATEST_VERSION}..."
echo
if ! wget "$DOWNLOAD_URL" -O "$DOWNLOAD_DIR/dart-sass-${LATEST_VERSION}-linux-x64.tar.gz"; then
  log_error "Failed to download Dart Sass version ${LATEST_VERSION}. Exiting."
  exit 1
fi
echo
log "Successfully downloaded Dart Sass version ${LATEST_VERSION} to $DOWNLOAD_DIR."

log "Verifying the SHA-256 checksum..."
if ! verify_checksum "$DOWNLOAD_DIR/dart-sass-${LATEST_VERSION}-linux-x64.tar.gz" "$CHECKSUM"; then
  log_error "Dart Sass was not installed. Exiting."
  exit 1
fi

log "Extracting Dart Sass files..."
tar -xzf "$DOWNLOAD_DIR/dart-sass-${LATEST_VERSION}-linux-x64.tar.gz" -C "$DOWNLOAD_DIR"
echo

log "Ensuring target directory exists: /usr/local/dart-sass"
sudo mkdir -p /usr/local/dart-sass

log "Removing any existing Dart Sass installation in /usr/local/dart-sass..."
sudo rm -rf /usr/local/dart-sass/*

log "Installing Dart Sass to /usr/local/dart-sass..."
if ! sudo mv "$DOWNLOAD_DIR/dart-sass"/* /usr/local/dart-sass/; then
  log_error "Failed to move Dart Sass files to /usr/local/dart-sass. Exiting."
  exit 1
fi
log "Dart Sass version ${LATEST_VERSION} installed successfully."

log "Cleaning up temporary files..."
rm -r "$DOWNLOAD_DIR/dart-sass-${LATEST_VERSION}-linux-x64.tar.gz"
rm -rf "$DOWNLOAD_DIR/dart-sass"
log "Cleanup complete."

# Verify if Sass is accessible after installation
if ! command -v sass &>/dev/null; then
  log_error "Sass command not found. You may need to add Dart Sass to your PATH."
  log_error "To do this, add the following line to your ~/.bashrc or ~/.bash_profile:"
  log_error "export PATH=\$PATH:/usr/local/dart-sass"
  exit 1
else
  log "Verification: Sass is installed and available."
  log "Sass version: $(sass --version)"
fi

log "Script execution completed."
