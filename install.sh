#!/bin/bash

# New Mac Setup Script
# This script installs all necessary tools and dependencies for your development projects
# Run this script with: bash install.sh

set -e  # Exit on any error

echo "======================================"
echo "Mac Development Environment Setup"
echo "======================================"
echo ""

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "ERROR: This script is designed for macOS only"
    exit 1
fi

# Function to print status messages
print_status() {
    echo ""
    echo ">>> $1"
    echo ""
}

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# ====================================
# 1. Install Homebrew
# ====================================
print_status "Installing Homebrew..."
if command_exists brew; then
    echo "Homebrew already installed"
else
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Add Homebrew to PATH for Apple Silicon Macs
    if [[ $(uname -m) == 'arm64' ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
fi

# ====================================
# 2. Install Core Tools
# ====================================
print_status "Installing core development tools..."

# Git
if command_exists git; then
    echo "Git already installed"
else
    brew install git
fi

# GitHub CLI
if command_exists gh; then
    echo "GitHub CLI already installed"
else
    brew install gh
fi

# Docker
if command_exists docker; then
    echo "Docker already installed"
else
    brew install --cask docker
    echo "NOTE: You'll need to manually start Docker Desktop after installation"
fi

# Command line utilities
print_status "Installing command line utilities..."
if command_exists wget; then
    echo "wget already installed"
else
    brew install wget
fi

if command_exists tree; then
    echo "tree already installed"
else
    brew install tree
fi

# ====================================
# 3. Install Programming Languages & Runtimes
# ====================================

# Python 3.12
print_status "Installing Python 3.12..."
if command_exists python3.12; then
    echo "Python 3.12 already installed"
else
    brew install python@3.12
fi

# Node.js (we'll install multiple versions with nvm)
print_status "Installing Node Version Manager (nvm)..."
if [ -d "$HOME/.nvm" ]; then
    echo "nvm already installed"
else
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash

    # Load nvm
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
fi

# Load nvm if not already loaded
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Install Node versions
print_status "Installing Node.js versions..."
nvm install 20  # For swipeshare (Firebase)
nvm install 23  # For medmatch2 and talkfish2

# Set Node 23 as default
nvm alias default 23

# Java 21 and 24
print_status "Installing Java 21 and 24..."
if command_exists java && [[ $(java -version 2>&1 | head -n 1 | cut -d'"' -f2 | cut -d'.' -f1) == "21" ]]; then
    echo "Java 21 already installed"
else
    brew install openjdk@21
    # Add to PATH
    echo 'export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"' >> ~/.zprofile
    export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"
fi

if brew list openjdk@24 &>/dev/null; then
    echo "Java 24 already installed"
else
    brew install openjdk@24
fi

# Flutter & Dart (for swipeshare)
print_status "Installing Flutter..."
if command_exists flutter; then
    echo "Flutter already installed"
else
    brew install --cask flutter
fi

# ====================================
# 4. Install Python Tools
# ====================================
print_status "Installing Python development tools..."

# Install virtualenv
pip3 install virtualenv

# MkDocs for documentation
pip3 install mkdocs mkdocs-material pymdown-extensions

# ====================================
# 5. Install IDEs and Applications
# ====================================
print_status "Installing applications..."

# iTerm2
if [ -d "/Applications/iTerm.app" ]; then
    echo "iTerm2 already installed"
else
    brew install --cask iterm2
fi

# Rectangle (window management)
if [ -d "/Applications/Rectangle.app" ]; then
    echo "Rectangle already installed"
else
    brew install --cask rectangle
fi

# Raycast
if [ -d "/Applications/Raycast.app" ]; then
    echo "Raycast already installed"
else
    brew install --cask raycast
fi

# IntelliJ IDEA
if [ -d "/Applications/IntelliJ IDEA.app" ] || [ -d "/Applications/IntelliJ IDEA CE.app" ]; then
    echo "IntelliJ IDEA already installed"
else
    brew install --cask intellij-idea-ce
    echo "NOTE: IntelliJ IDEA Community Edition installed. For Ultimate, install manually or use: brew install --cask intellij-idea"
fi

# VS Code
if [ -d "/Applications/Visual Studio Code.app" ]; then
    echo "VS Code already installed"
else
    brew install --cask visual-studio-code
fi

# Bruno (API testing)
if [ -d "/Applications/Bruno.app" ]; then
    echo "Bruno already installed"
else
    brew install --cask bruno
fi

# Google Chrome
if [ -d "/Applications/Google Chrome.app" ]; then
    echo "Google Chrome already installed"
else
    brew install --cask google-chrome
fi

# Slack
if [ -d "/Applications/Slack.app" ]; then
    echo "Slack already installed"
else
    brew install --cask slack
fi

# ====================================
# 6. Install VS Code Extensions
# ====================================
print_status "Installing VS Code extensions..."

if command_exists code; then
    # Read extensions from file and install
    if [ -f "vscode-extensions.txt" ]; then
        while IFS= read -r extension; do
            # Skip empty lines and comments
            [[ -z "$extension" || "$extension" =~ ^# ]] && continue
            echo "Installing: $extension"
            code --install-extension "$extension" --force
        done < vscode-extensions.txt
    else
        echo "WARNING: vscode-extensions.txt not found. Skipping VS Code extension installation."
    fi
else
    echo "VS Code CLI not available yet. Run install-vscode-extensions.sh after restarting terminal."
fi

# ====================================
# 7. Configure Git
# ====================================
print_status "Configuring Git..."

# User information
git config --global user.name "Nicolas Asanov"
git config --global user.email "nicolas.a.asanov@gmail.com"

# Essential settings
git config --global push.autoSetupRemote true     # Auto-setup remote tracking for new branches
git config --global pull.rebase false             # Use merge strategy for pulls (not rebase)
git config --global init.defaultBranch main       # Use 'main' as default branch name
git config --global core.autocrlf input           # Handle line endings properly on Mac/Linux

# VS Code integration
git config --global core.editor "code --wait"     # Use VS Code as git editor
git config --global diff.tool vscode              # Use VS Code for diffs
git config --global difftool.vscode.cmd 'code --wait --diff $LOCAL $REMOTE'
git config --global merge.tool vscode             # Use VS Code for merge conflicts
git config --global mergetool.vscode.cmd 'code --wait $MERGED'

# Quality of life improvements
git config --global fetch.prune true              # Auto-cleanup deleted remote branches
git config --global rerere.enabled true           # Remember how you resolved merge conflicts

echo "Git configured with:"
echo "  Name: $(git config --global user.name)"
echo "  Email: $(git config --global user.email)"
echo "  Default branch: $(git config --global init.defaultBranch)"
echo "  Editor: VS Code"
echo "  Auto-setup remote: enabled"
echo "  Fetch prune: enabled"
echo "  Rerere: enabled"

# ====================================
# 8. Firebase CLI (for swipeshare)
# ====================================
print_status "Installing Firebase CLI..."
if command_exists firebase; then
    echo "Firebase CLI already installed"
else
    npm install -g firebase-tools
fi

# ====================================
# 9. Clone Repositories
# ====================================
print_status "Cloning repositories to ~/Projects/Code..."

# Create Projects directory if it doesn't exist
mkdir -p ~/Projects/Code

# Clone party-registration
if [ -d ~/Projects/Code/party-registration ]; then
    echo "party-registration already exists, skipping"
else
    echo "Cloning party-registration..."
    git clone https://github.com/cssgunc/party-registration.git ~/Projects/Code/party-registration
fi

# Clone swipeshare
if [ -d ~/Projects/Code/swipeshare ]; then
    echo "swipeshare already exists, skipping"
else
    echo "Cloning swipeshare..."
    git clone https://github.com/aryavenkatesan/Swipeshare.git ~/Projects/Code/swipeshare
fi

echo "Repositories cloned to ~/Projects/Code"

# ====================================
# 10. Setup Party Registration
# ====================================
print_status "Setting up party-registration project..."

if [ -d ~/Projects/Code/party-registration ]; then
    # Copy environment templates
    if [ ! -f ~/Projects/Code/party-registration/frontend/.env.local ]; then
        echo "Creating frontend .env.local..."
        cp ~/Projects/Code/party-registration/frontend/.env.template ~/Projects/Code/party-registration/frontend/.env.local
    else
        echo "Frontend .env.local already exists"
    fi

    if [ ! -f ~/Projects/Code/party-registration/backend/.env ]; then
        echo "Creating backend .env..."
        cp ~/Projects/Code/party-registration/backend/.env.template ~/Projects/Code/party-registration/backend/.env
    else
        echo "Backend .env already exists"
    fi

    echo ""
    echo "Party Registration setup complete!"
    echo "Next steps:"
    echo "  1. Open ~/Projects/Code/party-registration in VS Code"
    echo "  2. Press Cmd+Shift+P and run 'Dev Containers: Rebuild and Reopen in Container'"
    echo "  3. Wait for the container to build (this may take several minutes)"
    echo "  4. Once built, you can run the app using the VS Code debugger"
else
    echo "party-registration not found, skipping setup"
fi

# ====================================
# Summary
# ====================================
echo ""
echo "======================================"
echo "Installation Complete!"
echo "======================================"
echo ""
echo "Installed versions:"
echo "  - Homebrew: $(brew --version | head -n 1)"
echo "  - Git: $(git --version)"
echo "  - Python 3.12: $(python3.12 --version 2>/dev/null || echo 'Not found')"
echo "  - Node.js (default): $(node --version)"
echo "  - Java: $(java -version 2>&1 | head -n 1)"
echo "  - Flutter: $(flutter --version | head -n 1)"
echo ""
echo "IMPORTANT NEXT STEPS:"
echo "1. Restart your terminal to ensure all PATH changes take effect"
echo "2. Start Docker Desktop from Applications folder"
echo "3. (Optional) Run: bash new-mac/prebuild-docker-images.sh to pre-pull Docker images"
echo "   This will make Dev Container builds much faster!"
echo "4. If VS Code extensions didn't install, run: bash install-vscode-extensions.sh"
echo "5. Review project-specific setup instructions in SETUP.md"
echo ""
echo "For project-specific dependencies, navigate to each project and run:"
echo "  - party-registration: See SETUP.md section 'Party Registration'"
echo "  - medmatch2: See SETUP.md section 'MedMatch2'"
echo "  - talkfish2: See SETUP.md section 'Talkfish2'"
echo "  - swipeshare: See SETUP.md section 'SwipeShare'"
echo ""
