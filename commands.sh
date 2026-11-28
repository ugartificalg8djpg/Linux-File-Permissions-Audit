#!/bin/bash
# File permissions audit: research team project directory

# Read the directory, hidden files included
ls -la ~/projects

# The changes that were required
chmod o-w  ~/projects/project_k.txt    # other users could write to it
chmod ug=r ~/projects/.project_x.txt   # archived: user and group read only
chmod g-x  ~/projects/drafts           # removing x on a directory revokes entry

# Verify
ls -la ~/projects
