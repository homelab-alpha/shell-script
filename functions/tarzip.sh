#!/bin/bash

# Filename: tarzip.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-26T09:21:00+00:00
# Version: 1.1

# Description: This script creates an encrypted .zip archive of a directory,
# using tar and 7-Zip. The archive is encrypted with AES-256.

# Requirements: 7-Zip (7z, 7zz, or 7za) to create and to extract the archive.
# unzip cannot extract a zip archive that is encrypted with AES.

# Usage: tarzip <directory>

# Function: tarzip
# Creates "<name> [<timestamp>].tar", puts it in an encrypted .tar.zip (7-Zip
# asks for a password), removes the .tar, refuses an empty password, and tests the
# .zip file (7-Zip asks for the same password again).

function tarzip() {
  local input_folder
  input_folder="$1"

  if [ $# -ne 1 ]; then
    echo "Usage: tarzip <folder>"
    return 1
  fi

  if [ ! -d "$input_folder" ]; then
    echo "Error: '$input_folder' is not a valid directory."
    return 1
  fi

  local cmd
  cmd="$(command -v 7z || command -v 7zz || command -v 7za)"
  if [ -z "$cmd" ]; then
    echo "Error: 7-Zip (7z) is not installed."
    return 1
  fi

  local timestamp
  timestamp="$(date +'%b %d, %Y - %H%M%S')"

  local tmp_file
  tmp_file="${input_folder%/} [$timestamp].tar"

  local zip_file
  zip_file="${input_folder%/} [$timestamp].tar.zip"

  echo "Creating .tar archive for $input_folder..."
  tar --create --file="$tmp_file" --verbose "$input_folder" || return 1

  local size
  size=$(stat -c "%s" "$tmp_file" 2>/dev/null)
  [ -z "$size" ] && size=$(stat -f "%z" "$tmp_file" 2>/dev/null)

  echo ""
  echo "Size of $tmp_file: $size bytes"

  # -p without a value lets 7-Zip ask for the password, so it is not in the
  # process list or in the shell history
  echo ""
  echo "Compressing and encrypting .tar using $cmd..."
  if ! "$cmd" a -tzip -mem=AES256 -mx=9 -p -- "$zip_file" "$tmp_file"; then
    command rm -f "$tmp_file" "$zip_file"
    return 1
  fi
  command rm -f "$tmp_file"

  # An archive that opens with an empty password is not protected
  if printf '\n' | "$cmd" t -- "$zip_file" >/dev/null 2>&1; then
    echo "Error: the password is empty, so the archive is not protected."
    command rm -f "$zip_file"
    return 1
  fi

  # 7-Zip asks for the password only once above, so this also finds a typo
  echo ""
  echo "Verifying $zip_file using $cmd. Enter the same password again..."
  if ! "$cmd" t -- "$zip_file"; then
    echo "Error: the verification failed. Remove $zip_file and try again."
    return 1
  fi

  echo ""
  echo "$zip_file has been successfully created and verified."
  chmod 644 "$zip_file"
}
