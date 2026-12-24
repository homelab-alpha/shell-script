#!/bin/bash

# Filename: encrypt_and_decrypt.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-24T08:30:00+01:00
# Version: 1.1

# Description: This script provides functions to encrypt and decrypt a file
# with OpenSSL: AES-256 in CTR mode, with a key derived from a passphrase
# (PBKDF2). A directory must be put in an archive first (see targzip).

# Function: file-encrypt
# Encrypts a file to <file>.aes256. OpenSSL asks for the passphrase.
# Usage: file-encrypt <input_file>
function file-encrypt() {
    if [ -z "$1" ]; then
        echo "Usage: file-encrypt <input_file>"
        return 1
    fi

    local input="$1"
    local output="${input}.aes256"

    if [ -e "$output" ]; then
        echo "Error: Output file already exists. Please choose a different name."
        return 1
    fi

    openssl enc -aes-256-ctr -pbkdf2 -salt -in "$input" -out "$output"
    if openssl_exit_code=$? && [ $openssl_exit_code -eq 0 ]; then
        echo ""
        echo "${input} has been successfully encrypted as ${output}."
        chmod 644 "$output"
    else
        echo "Encryption failed."
    fi
}

# Function: file-decrypt
# Decrypts a file that file-encrypt created, to the name without .aes256. Only
# the owner can read the decrypted file.
# Usage: file-decrypt <input_file>

function file-decrypt() {
    if [ -z "$1" ]; then
        echo "Usage: file-decrypt <input_file>"
        return 1
    fi

    local input="$1"
    local output="${input%.aes256}"

    if [ -e "$output" ]; then
        echo "Error: Output file already exists. Please choose a different name."
        return 1
    fi

    # The umask keeps the file private while OpenSSL writes it
    (umask 077 && openssl enc -aes-256-ctr -pbkdf2 -d -salt -in "$input" -out "$output")
    if openssl_exit_code=$? && [ $openssl_exit_code -eq 0 ]; then
        echo ""
        echo "${input} has been successfully decrypted as ${output}."
        chmod 600 "$output"
    else
        echo "Decryption failed."
    fi
}
