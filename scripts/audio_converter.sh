#!/bin/bash

# Filename: audio_converter.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-01T14:00:00+00:00
# Version: 1.1

# Description: This script converts audio files in various formats
# (m4a, mp3, wma) to MP3 format with a bitrate of 128k, 44.1kHz sampling rate,
# and 2-channel audio.

# Dependencies: ffmpeg

# Usage: ./audio_converter.sh

# Stop early when ffmpeg is missing
if ! command -v ffmpeg &>/dev/null; then
  echo "ERROR: ffmpeg is not installed."
  exit 1
fi

# Enable case-insensitive matching
shopt -s nocasematch

# Define the directory for converted files
working_directory="./mp3_converted"

# Check if the directory exists, if not, create it
if [ ! -d "$working_directory" ]; then
  echo "Convert directory does not exist: $working_directory"
  mkdir -p "$working_directory" || exit 1
  echo "Convert directory created: $working_directory"
fi

failed=0

# Loop through each file in the current directory
for i in *; do
  case $i in
  *.mp3 | *.m4a | *.wma)
    # Strip the extension, whatever its case
    output="$working_directory/${i%.*}.mp3"

    if [ -e "$output" ]; then
      echo "Skipping $i: $output already exists"
    elif ffmpeg -nostdin -n -i "./$i" -map_metadata 0 -vn -acodec libmp3lame -ac 2 -ab 128k -ar 44100 "$output"; then
      echo "$i converted to MP3"
    else
      echo "ERROR: failed to convert $i"
      failed=1
    fi
    ;;
  *)
    echo "Skipping unrecognized file: $i"
    ;;
  esac
done

# Disable case-insensitive matching
shopt -u nocasematch

exit "$failed"
