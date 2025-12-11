#!/bin/bash

# VS Code Extensions Installation Script
# Run this if the main install script didn't install VS Code extensions
# (usually because you need to restart terminal first)

set -e

echo "======================================"
echo "Installing VS Code Extensions"
echo "======================================"
echo ""

# Check if code command exists
if ! command -v code &> /dev/null; then
    echo "ERROR: 'code' command not found"
    echo ""
    echo "Please ensure VS Code is installed and the 'code' command is in your PATH."
    echo "To add 'code' to PATH:"
    echo "  1. Open VS Code"
    echo "  2. Press Cmd+Shift+P"
    echo "  3. Type 'shell command'"
    echo "  4. Select 'Install code command in PATH'"
    echo ""
    exit 1
fi

# Read extensions from file and install
if [ ! -f "vscode-extensions.txt" ]; then
    echo "ERROR: vscode-extensions.txt not found"
    exit 1
fi

total=$(grep -v '^#' vscode-extensions.txt | grep -v '^$' | wc -l | tr -d ' ')
current=0

while IFS= read -r extension; do
    # Skip empty lines and comments
    [[ -z "$extension" || "$extension" =~ ^# ]] && continue

    current=$((current + 1))
    echo "[$current/$total] Installing: $extension"
    code --install-extension "$extension" --force
done < vscode-extensions.txt

echo ""
echo "======================================"
echo "All VS Code extensions installed!"
echo "======================================"
