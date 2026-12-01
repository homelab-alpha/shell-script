#!/bin/bash

# Filename: mkdirg.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-01T14:00:00+00:00
# Version: 1.1

# Description: This script creates a directory if it doesn't exist and navigates
# into it.

# Function: mkdirg
# Parameters:
#   $1: The name of the directory to create.
# Returns:
#   0 if successful, 1 otherwise.

# Function to make directory and navigate into it
function mkdirg() {
  # Check if the correct number of arguments is provided
  if [ $# -ne 1 ]; then
    echo "Usage: mkdirg directory_name"
    return 1
  fi

  # Store the directory name provided as an argument
  local directory_name="$1"

  # Check if the directory already exists
  if [ -d "$directory_name" ]; then
    echo "Directory already exists: $directory_name"
    return 1
  fi

  # Create the directory and navigate into it
  mkdir -p "$directory_name" && cd "$directory_name" || return 1
}
