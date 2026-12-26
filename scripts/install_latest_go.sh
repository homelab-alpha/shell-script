#!/bin/bash

# Filename: install_latest_go.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-26T09:21:00+00:00
# Version: 1.3.0

# Description: This script fetches the latest version of Go from the official Go
# download page, downloads it, verifies its SHA-256 checksum, installs it to
# /usr/local/go, and cleans up the downloaded files.

# Usage: ./install_latest_go.sh

# Define log directory and log file
LOG_DIR="$HOME/.bash-script"
LOG_FILE="$LOG_DIR/install_latest_go.log"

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

log "Checking current installed version of Go (if available)..."
if command -v go &>/dev/null; then
  log "Go version: $(go version)"
else
  log "Go is not currently installed."
fi

log "Fetching the latest version of Go from the official download page..."
LATEST_VERSION=$(curl -s https://go.dev/VERSION?m=text | head -n 1 | sed 's/^go//')

# If the version cannot be determined, log an error and exit
if [ -z "$LATEST_VERSION" ]; then
  log_error "Failed to fetch the latest version of Go. Exiting."
  exit 1
fi
log "Latest version of Go: $LATEST_VERSION"

# Construct the download URL for the latest Go tarball
DOWNLOAD_URL="https://go.dev/dl/go${LATEST_VERSION}.linux-amd64.tar.gz"
log "Constructed download URL: $DOWNLOAD_URL"

# The Go download page publishes the SHA-256 checksum of every file as JSON
CHECKSUM=$(curl -fsSL "https://go.dev/dl/?mode=json" | awk -F'"' -v file="go${LATEST_VERSION}.linux-amd64.tar.gz" '
  $2 == "filename" { name = $4 }
  $2 == "sha256" && name == file && !found { print $4; found = 1 }
')

# Set the directory where the tarball will be downloaded
DOWNLOAD_DIR="$HOME/Downloads"
log "Download directory: $DOWNLOAD_DIR"

log "Downloading Go version ${LATEST_VERSION}..."
echo
if ! wget "$DOWNLOAD_URL" -O "$DOWNLOAD_DIR/go${LATEST_VERSION}.linux-amd64.tar.gz"; then
  log_error "Failed to download Go version ${LATEST_VERSION}. Exiting."
  exit 1
fi
echo
log "Successfully downloaded Go version ${LATEST_VERSION} to $DOWNLOAD_DIR."

log "Verifying the SHA-256 checksum..."
if ! verify_checksum "$DOWNLOAD_DIR/go${LATEST_VERSION}.linux-amd64.tar.gz" "$CHECKSUM"; then
  log_error "Go was not installed. Exiting."
  exit 1
fi

log "Extracting Go files..."

# Decompress the tarball (will create a .tar file)
if gzip -d "$DOWNLOAD_DIR/go${LATEST_VERSION}.linux-amd64.tar.gz"; then
  log "Decompression of the tarball was successful."
else
  log_error "Failed to decompress Go tarball. Exiting."
  exit 1
fi

# Extract the tar file
if tar -xf "$DOWNLOAD_DIR/go${LATEST_VERSION}.linux-amd64.tar" -C "$DOWNLOAD_DIR"; then
  log "Extraction of the tar file was successful."
else
  log_error "Failed to extract Go tar file. Exiting."
  exit 1
fi

log "Ensuring target directory exists: /usr/local/go"
sudo mkdir -p /usr/local/go

log "Removing any existing Go installation in /usr/local/go..."
sudo rm -rf /usr/local/go

log "Installing Go to /usr/local/go..."
if ! sudo mv "$DOWNLOAD_DIR/go" /usr/local/; then
  log_error "Failed to move Go files to /usr/local/go. Exiting."
  exit 1
fi
log "Go version ${LATEST_VERSION} installed successfully to /usr/local/go."

log "Cleaning up temporary files..."
rm "$DOWNLOAD_DIR/go${LATEST_VERSION}.linux-amd64.tar"
log "Cleanup complete."

# Verify if Go was installed successfully and is available in the PATH
if ! command -v go &>/dev/null; then
  log_error "Go command not found. You may need to add Go to your PATH."
  log_error "To do this, add the following line to your ~/.bashrc or ~/.bash_profile:"
  log_error "export PATH=\$PATH:/usr/local/go/bin"
  exit 1
else
  log "Verification: Go is installed and available."
  log "Go version: $(go version)"
fi

log "Script execution completed."
