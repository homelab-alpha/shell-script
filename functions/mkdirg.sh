#!/bin/bash

# Filename: mkdirg.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-01T14:00:00+00:00
# Version: 1.1

# Description: This script creates a directory, with its parent directories
# when needed, and enters it. It stops when the directory already exists.

# Function: mkdirg
# Parameters:
#   $1: The name of the directory to create.
# Returns:
#   0 if successful, 1 otherwise.

function mkdirg() {
  if [ $# -ne 1 ]; then
    echo "Usage: mkdirg directory_name"
    return 1
  fi

  local directory_name="$1"

  if [ -d "$directory_name" ]; then
    echo "Directory already exists: $directory_name"
    return 1
  fi

  mkdir -p "$directory_name" && cd "$directory_name" || return 1
}
