#!/bin/bash

# Filename: mvg.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-01T14:00:00+00:00
# Version: 1.1

# Description: This script moves a file or directory to a specified directory
# and then enters the moved directory, or the destination for a single file.

# Example usage: source_file.txt destination_directory/

# Function: mvg

function mvg() {
  # Check the number of arguments
  if [ $# -ne 2 ]; then
    echo "Usage: mvg source destination"
    return 1
  fi

  local source="$1"
  local destination="$2"

  # Check if source exists
  if [ ! -e "$source" ]; then
    echo "Source does not exist: $source"
    return 1
  fi

  # Check if destination exists and is a directory
  if [ ! -d "$destination" ]; then
    echo "Destination is not a directory: $destination"
    return 1
  fi

  # Move the source
  local name
  name=$(basename "$source")
  mv "$source" "$destination" || return 1

  # Enter the moved directory, or the destination directory for a file
  if [ -d "$destination/$name" ]; then
    cd "$destination/$name" || return 1
  else
    cd "$destination" || return 1
  fi
}
