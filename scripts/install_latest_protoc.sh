#!/bin/bash

# Filename: install_latest_protoc.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-26T09:21:00+00:00
# Version: 1.1.0

# Description: This script fetches the latest version of protoc (Protocol Buffers) from the
# official GitHub repository, downloads it, verifies its SHA-256 checksum,
# installs it to /usr/local/protoc, and cleans up the downloaded files.

# Usage: ./install_latest_protoc.sh

# Define log directory and log file
LOG_DIR="$HOME/.bash-script"
LOG_FILE="$LOG_DIR/install_latest_protoc.log"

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

log "Checking current installed version of Protoc (if available)..."
if command -v protoc &>/dev/null; then
  log "Protoc version: $(protoc --version)"
else
  log "Protoc is not currently installed."
fi

log "Fetching the latest version of Protoc from the GitHub API..."
RELEASE_JSON=$(curl -fsSL https://api.github.com/repos/protocolbuffers/protobuf/releases/latest)
LATEST_VERSION=$(grep '"tag_name":' <<<"$RELEASE_JSON" | sed -E 's/.*"([^"]+)".*/\1/')

# Exit if the version could not be fetched
if [ -z "$LATEST_VERSION" ]; then
  log_error "Unable to fetch the latest version of Protoc. Exiting."
  exit 1
fi
log "Latest version of Protoc: $LATEST_VERSION"

# Construct the download URL based on the latest version
DOWNLOAD_URL="https://github.com/protocolbuffers/protobuf/releases/download/${LATEST_VERSION}/protoc-${LATEST_VERSION#v}-linux-x86_64.zip"
log "Constructed download URL: $DOWNLOAD_URL"

# GitHub publishes the SHA-256 digest of every release file in the same response
CHECKSUM=$(awk -F'"' -v asset="protoc-${LATEST_VERSION#v}-linux-x86_64.zip" '
  $2 == "name" { name = $4 }
  $2 == "digest" && name == asset { sub(/^sha256:/, "", $4); print $4; exit }
' <<<"$RELEASE_JSON")

# Define the directory where the downloaded file will be saved
DOWNLOAD_DIR="$HOME/Downloads"
log "Download directory: $DOWNLOAD_DIR"

log "Downloading Protoc version ${LATEST_VERSION}..."
echo
if ! wget "$DOWNLOAD_URL" -O "$DOWNLOAD_DIR/protoc-${LATEST_VERSION}-linux-x86_64.zip"; then
  log_error "Failed to download Protoc version ${LATEST_VERSION}. Exiting."
  exit 1
fi
echo
log "Successfully downloaded Protoc version ${LATEST_VERSION} to $DOWNLOAD_DIR."

log "Verifying the SHA-256 checksum..."
if ! verify_checksum "$DOWNLOAD_DIR/protoc-${LATEST_VERSION}-linux-x86_64.zip" "$CHECKSUM"; then
  log_error "Protoc was not installed. Exiting."
  exit 1
fi

log "Extracting Protoc files..."
unzip -o "$DOWNLOAD_DIR/protoc-${LATEST_VERSION}-linux-x86_64.zip" -d "$DOWNLOAD_DIR/protoc"
echo

log "Ensuring target directory exists: /usr/local/protoc"
sudo mkdir -p /usr/local/protoc

log "Removing any existing Protoc installation in /usr/local/protoc..."
sudo rm -rf /usr/local/protoc/*

log "Installing Protoc to /usr/local/protoc..."
if ! sudo mv "$DOWNLOAD_DIR/protoc"/* /usr/local/protoc/; then
  log_error "Failed to move Protoc files to /usr/local/protoc. Exiting."
  exit 1
fi
log "Protoc version ${LATEST_VERSION} installed successfully."

log "Cleaning up temporary files..."
rm -r "$DOWNLOAD_DIR/protoc-${LATEST_VERSION}-linux-x86_64.zip"
rm -rf "$DOWNLOAD_DIR/protoc"
log "Cleanup complete."

# Verify if Protoc is accessible after installation
if ! command -v protoc &>/dev/null; then
  log_error "Protoc command not found. You may need to add Protoc to your PATH."
  log_error "To do this, add the following line to your ~/.bashrc or ~/.bash_profile:"
  log_error "export PATH=\$PATH:/usr/local/protoc/bin"
  exit 1
else
  log "Verification: Protoc is installed and available."
  log "Protoc version: $(protoc --version)"
fi

log "Script execution completed."
