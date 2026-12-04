#!/bin/bash

# Filename: targzip.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-01T14:00:00+00:00
# Version: 1.1

# Description: This script creates a tar archive of a directory or file and
# compresses it using gzip.

# Usage: targzip <directory or file>

# Function: targzip
# Creates "<name> [<timestamp>].tar", verifies it, compresses it with gzip to
# .tar.gz, removes the .tar, and tests the compressed file.

function targzip() {
  local source
  source="$1"
  local timestamp
  timestamp=$(date +'%b %d, %Y - %H%M%S')
  local tmpFile
  tmpFile="${source%/} [$timestamp].tar"
  local compressedFile
  compressedFile="$tmpFile.gz"

  # Create tar archive
  tar --create --file="$tmpFile" --verify --verbose "$source" || return 1

  # GNU stat (Linux) uses -c%s, BSD stat (macOS) uses -f%z
  local size
  if stat --version &>/dev/null; then
    size=$(stat -c%s "$tmpFile")
  elif stat -f%z "$tmpFile" &>/dev/null; then
    size=$(stat -f%z "$tmpFile")
  else
    echo "Error: Unable to determine file size."
    return 1
  fi

  echo "Size of $tmpFile: $size bytes"

  local cmd="gzip"

  # Compress tar archive using gzip
  echo ""
  echo "Compressing .tar using $cmd."
  $cmd "$tmpFile" --best --rsyncable --verbose || return 1
  [ -f "$tmpFile" ] && rm "$tmpFile"

  # Verify the integrity of the compressed file
  echo ""
  echo "Verifying $compressedFile using $cmd."
  $cmd -t "$compressedFile" --verbose || return 1

  echo ""
  echo "$compressedFile has been successfully created and verified."
  chmod 644 "$compressedFile"
}
