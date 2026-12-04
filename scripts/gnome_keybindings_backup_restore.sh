#!/bin/bash

# Filename: gnome_keybindings_backup_restore.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-04T08:41:06+01:00
# Version: 1.0.1

# Description: This script makes a backup of the GNOME keybindings, or restores
# one. A backup is a folder in $HOME/Backup/Gnome/ named after the date and
# time. It holds a dump of all dconf settings and the keybindings of the GNOME
# window manager, Mutter, the media keys, and GNOME Shell.

# Requirements:
# - This script requires the 'dconf' utility to be installed on your system.
#   You can install it using the package manager of your Linux distribution.

# Usage: ./gnome_keybindings_backup_restore.sh

# Run the script in a terminal. When prompted, choose whether to make a backup
# of GNOME keybindings (option 1) or restore from a previous backup (option 2).

# Options:
#   1. Make a backup of GNOME keybindings
#   2. Restore the backup of GNOME keybindings

# Examples:

# Example 1: Create a backup of GNOME keybindings
#   ./gnome_keybindings_backup_restore.sh
#   Please choose an option:
#   1. Perform Backup
#   2. Perform Restore
#   Enter your choice (1 or 2): 1
#   Backup completed successfully. Backup directory: ...

# Example 2: Restore GNOME keybindings from a backup
#   ./gnome_keybindings_backup_restore.sh
#   Please choose an option:
#   1. Perform Backup
#   2. Perform Restore
#   Enter your choice (1 or 2): 2
#   Available backups:
#   1. Keybindings [...]
#   Enter the number of the backup you want to restore: 1
#   Backup restored successfully from: ...

# Notes:
# - Run the script as the user whose keybindings you want to save or restore,
#   without sudo: dconf works on the settings of the user that runs it.
# - A restore first resets the keybindings to their defaults, then loads the
#   backup. The full dconf dump (dconf.conf) is not restored.

# Function to create the folder of a new backup
check_create_backup_dir() {
  backup_dir="$HOME/Backup/Gnome/Keybindings $(date +'[%b %d, %Y %H:%M:%S]')"
  if [ ! -d "$backup_dir" ]; then
    mkdir -p "$backup_dir"
    echo "Backup directory created: $backup_dir"
  fi
}

# Function to perform backup
perform_backup() {
  # check_create_backup_dir sets backup_dir; use that folder, not a new name.
  check_create_backup_dir

  dconf dump / >"$backup_dir/dconf.conf"
  dconf dump /org/gnome/desktop/wm/keybindings/ >"$backup_dir/desktop_wm_keybindings"
  dconf dump /org/gnome/mutter/keybindings/ >"$backup_dir/mutter_keybindings"
  dconf dump /org/gnome/mutter/wayland/keybindings/ >"$backup_dir/mutter_wayland_keybindings"
  dconf dump /org/gnome/settings-daemon/plugins/media-keys/ >"$backup_dir/settings-daemon_plugins_media_keys"
  dconf dump /org/gnome/shell/keybindings/ >"$backup_dir/shell_keybindings"

  echo "Backup completed successfully. Backup directory: $backup_dir"
}

# Function to restore the keybindings from a backup that the user selects
perform_restore() {
  backup_recovery_dir="$HOME/Backup/Gnome"

  # Check for available backups
  backups=("$backup_recovery_dir"/*)
  if [ ${#backups[@]} -eq 0 ]; then
    echo "No backups found."
    exit 1
  fi

  # Let the user choose which backup to restore
  echo "Available backups:"
  for ((i = 0; i < ${#backups[@]}; i++)); do
    echo "$((i + 1)). $(basename "${backups[$i]}")"
  done
  read -r -p "Enter the number of the backup you want to restore: " choice

  # Validate user input
  re='^[0-9]+$'
  if ! [[ $choice =~ $re ]]; then
    echo "Invalid input: Please enter a number."
    exit 1
  fi

  index=$((choice - 1))
  if [ $index -lt 0 ] || [ $index -ge ${#backups[@]} ]; then
    echo "Invalid backup number."
    exit 1
  fi

  selected_backup="${backups[$index]}"

  # Reset keybindings configurations to default values
  dconf reset -f /org/gnome/desktop/wm/keybindings/
  dconf reset -f /org/gnome/mutter/keybindings/
  dconf reset -f /org/gnome/mutter/wayland/keybindings/
  dconf reset -f /org/gnome/settings-daemon/plugins/media-keys/
  dconf reset -f /org/gnome/shell/keybindings/

  # Give dconf a moment to apply the reset before the backup is loaded
  sleep 0.5

  # Restore from selected backup
  dconf load /org/gnome/desktop/wm/keybindings/ <"$selected_backup/desktop_wm_keybindings"
  dconf load /org/gnome/mutter/keybindings/ <"$selected_backup/mutter_keybindings"
  dconf load /org/gnome/mutter/wayland/keybindings/ <"$selected_backup/mutter_wayland_keybindings"
  dconf load /org/gnome/settings-daemon/plugins/media-keys/ <"$selected_backup/settings-daemon_plugins_media_keys"
  dconf load /org/gnome/shell/keybindings/ <"$selected_backup/shell_keybindings"

  echo "Backup restored successfully from: $selected_backup"
}

# Main menu
echo "Welcome to the GNOME Keybindings Backup and Restore Script."
echo "Please choose an option:"
echo "1. Perform Backup"
echo "2. Perform Restore"
read -r -p "Enter your choice (1 or 2): " choice

case $choice in
1) perform_backup ;;
2) perform_restore ;;
*) echo "Invalid choice. Please enter either 1 or 2." ;;
esac

