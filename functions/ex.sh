#!/bin/bash

# Filename: ex.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-26T09:21:00+00:00
# Version: 1.1

# Description: This script provides a convenient way to extract various archive
# formats including tar, zip, gzip, bzip2, rar, etc. It simplifies the
# extraction process by automatically detecting the file format and applying the
# appropriate extraction method.

# Usage: ex <archive_file>

# Function: ex

# Function to extract various archive formats
function ex() {
  if [ -f "$1" ]; then
    # The first pattern that matches wins, so the double extensions (.tar.bz2,
    # .tar.gz, .tar.zip, .pax.Z) come before the single ones (.bz2, .gz, .zip, .Z).
    case "$1" in
    *.tar.bz2) tar -jxvf "$1" ;;
    *.tar.gz) tar -zxvf "$1" ;;
    *.bz2) bunzip2 "$1" ;;
    *.dmg) hdiutil mount "$1" ;; # macOS disk image: mounted, not extracted
    *.gz) gunzip "$1" ;;
    *.tar) tar -xvf "$1" ;;
    *.tbz2) tar -jxvf "$1" ;;
    *.tgz) tar -zxvf "$1" ;;
    *.tar.zip) "$(command -v 7z || command -v 7zz || command -v 7za || echo 7z)" x -- "$1" ;; # From tarzip: unzip does not support AES
    *.zip | *.ZIP) unzip "$1" ;;
    *.pax) pax -r <"$1" ;;
    *.pax.Z) uncompress "$1" --stdout | pax -r ;;
    *.rar) unrar x "$1" ;;
    *.Z) uncompress "$1" ;;
    *) echo "$1 cannot be extracted/mounted via ex()" ;;
    esac
  else
    echo "$1 is not a valid file"
  fi
}
