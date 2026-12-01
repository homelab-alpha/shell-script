#!/bin/bash

# Filename: maintain_git_repo.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-01T14:00:00+00:00
# Version: 1.1

# Description: This script replaces the history of the "main" branch with a
# single new commit and force-pushes it to "origin". The old history is removed
# from the branch. This can be useful after importing from another version
# control system. The script asks for confirmation before it changes anything.

# Usage: ./maintain_git_repo.sh

# Example:
# Run the script inside the repository and answer "yes" to continue. Make a
# backup first, for example with "git clone --mirror". Tell all team members,
# because they have to clone the repository again.

# Stop at the first command that fails
set -euo pipefail

# Check that everything the script needs is there before changing anything
if ! repository=$(git rev-parse --show-toplevel 2>/dev/null); then
  echo "ERROR: this is not a Git repository." >&2
  exit 1
fi
if ! remote_url=$(git remote get-url origin 2>/dev/null); then
  echo "ERROR: the remote \"origin\" does not exist." >&2
  exit 1
fi
if ! git show-ref --verify --quiet refs/heads/main; then
  echo "ERROR: the local branch \"main\" does not exist." >&2
  exit 1
fi
if git show-ref --verify --quiet refs/heads/cleaned-history; then
  echo "ERROR: the branch \"cleaned-history\" already exists." >&2
  exit 1
fi

# Ask for confirmation, because this cannot be undone on the remote
echo "Repository: $repository"
echo "Remote:     $remote_url"
echo
echo "This replaces the history of \"main\" with one commit and force-pushes it."
echo "All files that are not ignored go into that commit, also uncommitted ones."
read -r -p "Type \"yes\" to continue: " answer || answer=""
if [ "$answer" != "yes" ]; then
  echo "Aborted. Nothing was changed."
  exit 1
fi

# Create a new branch named "cleaned-history" without commit history
git checkout --orphan cleaned-history

# Add all files to the staging area
git add -A

# Make an initial commit with all files
git commit -m "maintenance: New start, a clean history"

# Delete the old "main" branch
git branch -D main

# Rename the current branch to "main"
git branch -m main

# Push the new "main" branch to the remote repository, forcing if necessary
git push -f origin main

exit 0
