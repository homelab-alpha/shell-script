#!/bin/bash

# Filename: cpg.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-01T14:00:00+00:00
# Version: 1.1

# Description: This script provides a function 'cpg' to copy files or
# directories from a source to a destination. It handles both single files and
# directories, including recursive copying.

# Usage: cpg source destination
#   - source: The file or directory to be copied.
#   - destination: The location where the source will be copied.

# Function: cpg
# A directory is copied into the destination directory, and the shell then
# enters the copy. A file is copied without changing the directory.

function cpg() {
  if [ $# -ne 2 ]; then
    echo "Usage: cpg source destination"
    return 1
  fi

  local source="$1"
  local destination="$2"

  if [ -d "$source" ]; then
    if [ -d "$destination" ]; then
      cp -r "$source" "$destination" && cd "$destination/$(basename "$source")" || return 1
    else
      echo "Destination is not a directory: $destination"
      return 1
    fi
  else
    cp "$source" "$destination"
  fi
}
