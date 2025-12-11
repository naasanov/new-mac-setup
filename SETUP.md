# New Mac Development Environment Setup Guide

Welcome! This guide will help you set up your new MacBook for all your development projects.

## Quick Start

The fastest way to get started is to run the automated installation script:

```bash
cd new-mac
bash install.sh
```

This script will install:
- Homebrew (package manager)
- Git, Docker, GitHub CLI
- Command line tools (wget, tree)
- Python 3.12 with virtualenv
- Node.js (versions 20 and 23 via nvm)
- Java 21 and 24
- Flutter & Dart
- iTerm2 (better terminal)
- Rectangle (window management)
- Raycast (productivity launcher)
- IntelliJ IDEA Community Edition
- VS Code
- Bruno (API testing)
- Google Chrome
- Slack
- Firebase CLI
- MkDocs (documentation)
- All your VS Code extensions

## Step-by-Step Manual Setup

If you prefer to install things manually or the script encounters issues, follow these steps:

### 1. Install Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

**Apple Silicon Macs only**: Add Homebrew to your PATH:
```bash
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

### 2. Install Core Tools

```bash
brew install git
brew install gh  # GitHub CLI
brew install wget
brew install tree
brew install --cask docker
```

After installing Docker, open Docker Desktop from your Applications folder.

### 3. Install Programming Languages

**Python 3.12:**
```bash
brew install python@3.12
```

**Node.js (via nvm):**
```bash
# Install nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash

# Restart terminal or run:
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Install Node versions
nvm install 20  # For swipeshare (Firebase)
nvm install 23  # For medmatch2, talkfish2
nvm alias default 23
```

**Java 21 and 24:**
```bash
brew install openjdk@21
brew install openjdk@24
echo 'export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"' >> ~/.zprofile
```

**Flutter:**
```bash
brew install --cask flutter
flutter doctor  # Check installation and follow any additional steps
```

### 4. Install Python Tools

```bash
pip3 install virtualenv
pip3 install mkdocs mkdocs-material pymdown-extensions
```

### 5. Install Applications

```bash
# Productivity tools
brew install --cask iterm2        # Better terminal
brew install --cask rectangle     # Window management
brew install --cask raycast       # Productivity launcher

# Development tools
brew install --cask intellij-idea-ce  # Or intellij-idea for Ultimate
brew install --cask visual-studio-code
brew install --cask bruno         # API testing

# General apps
brew install --cask google-chrome
brew install --cask slack
```

### 6. Install VS Code Extensions

After installing VS Code, restart your terminal and run:

```bash
bash install-vscode-extensions.sh
```

Or install the 'code' command manually:
1. Open VS Code
2. Press `Cmd+Shift+P`
3. Type "shell command"
4. Select "Install 'code' command in PATH"

Then run the script above.

### 7. Configure Git

```bash
# User information
git config --global user.name "Nicolas Asanov"
git config --global user.email "nicolas.a.asanov@gmail.com"

# Essential settings
git config --global push.autoSetupRemote true     # Auto-setup remote tracking
git config --global pull.rebase false             # Use merge strategy for pulls
git config --global init.defaultBranch main       # Use 'main' as default branch
git config --global core.autocrlf input           # Handle line endings on Mac/Linux

# VS Code integration
git config --global core.editor "code --wait"     # Use VS Code as git editor
git config --global diff.tool vscode
git config --global difftool.vscode.cmd 'code --wait --diff $LOCAL $REMOTE'
git config --global merge.tool vscode
git config --global mergetool.vscode.cmd 'code --wait $MERGED'

# Quality of life
git config --global fetch.prune true              # Auto-cleanup deleted remote branches
git config --global rerere.enabled true           # Remember conflict resolutions
```

### 8. Install Additional Tools

```bash
# Firebase CLI (for swipeshare)
npm install -g firebase-tools
```

### 9. Clone Repositories

The script automatically clones your repositories to `~/Projects/Code`. If you need to clone them manually:

```bash
# Create directory
mkdir -p ~/Projects/Code

# Clone repositories
git clone https://github.com/cssgunc/party-registration.git ~/Projects/Code/party-registration
git clone https://github.com/aryavenkatesan/Swipeshare.git ~/Projects/Code/swipeshare
```

**Note:** You'll need to manually clone medmatch2 and talkfish2 if you have access to those repositories.

### 10. Pre-pull Docker Images (Optional but Recommended)

To make Dev Container builds much faster, pre-pull the base Docker images:

```bash
bash new-mac/prebuild-docker-images.sh
```

This downloads the base images (Python 3.12, Node.js, PostgreSQL, MongoDB) that your Dev Containers will use. It takes 5-10 minutes but saves time on every Dev Container build.

### 11. Post-Installation Setup

**iTerm2:**
- Open iTerm2 from Applications
- Set it as your default terminal (iTerm2 > Make iTerm2 Default Term)
- Optionally install a theme from https://iterm2colorschemes.com/

**Rectangle:**
- Open Rectangle from Applications
- Grant accessibility permissions when prompted
- Learn keyboard shortcuts (default: Cmd+Option+Arrow keys)

**Raycast:**
- Open Raycast from Applications
- Grant accessibility permissions when prompted
- Set hotkey (default: Cmd+Space, replacing Spotlight)
- Explore extensions and customize to your liking

**GitHub CLI:**
- Authenticate with: `gh auth login`
- Follow the prompts to connect your GitHub account

---

## Project-Specific Setup

After completing the general setup above, configure each project:

### Party Registration

**Requirements:**
- Python 3.12
- Docker (includes PostgreSQL and Node.js 22 in container)

**Setup:**

The installation script automatically:
- Clones the repository to `~/Projects/Code/party-registration`
- Copies `.env.template` to `.env.local` (frontend)
- Copies `.env.template` to `.env` (backend)

**To run the project:**

1. Open the project in VS Code:
   ```bash
   code ~/Projects/Code/party-registration
   ```

2. Open Dev Container:
   - Press `Cmd+Shift+P`
   - Run: `Dev Containers: Rebuild and Reopen in Container`
   - Wait for the container to build (may take 5-10 minutes first time)

3. Run the app using VS Code Debugger:
   - Navigate to "Run and Debug" tab (or press `Cmd+Shift+D`)
   - Select "Full Stack" from the dropdown
   - Press the green play button

**Or run manually:**

Backend:
```bash
cd ~/Projects/Code/party-registration/backend/src
fastapi dev
```

Frontend (in new terminal):
```bash
cd ~/Projects/Code/party-registration/frontend
npm run dev
```

**Access:**
- Frontend: http://localhost:3000
- Backend API: http://localhost:8000
- API Docs: http://localhost:8000/docs

**Optional - Reset Dev Data:**
If you haven't run the app in a day or more, reset mock data:
```bash
cd ~/Projects/Code/party-registration/backend
python -m script.reset_dev
```

---

### MedMatch2

**Requirements:**
- Node.js 23
- Docker (recommended for MongoDB)

**Setup:**

```bash
cd medmatch2

# Install dependencies using npm
npm install

# Set up server environment
cd server
cp .env.example .env  # If available, or create .env manually
# Edit .env with your MongoDB credentials:
#   DB_USERNAME=your_username
#   DB_PASSWORD=your_password
#   DB_HOST=radish.5ujpyx5.mongodb.net
#   DB_COLLECTION=medmatch
#   ACCESS_TOKEN_SECRET=your_secret
#   REFRESH_TOKEN_SECRET=your_other_secret

cd ..

# Start both client and server
npm start
```

**Access:**
- Client: http://localhost:3000 (or check console output)
- Server: http://localhost:4000

---

### Talkfish2

**Requirements:**
- Java 24
- Node.js 23
- Maven (included via wrapper)

**Setup:**

```bash
cd talkfish2

# Backend setup
cd talkfish
./mvnw clean install
# Start backend
./mvnw spring-boot:run
# Backend runs on http://localhost:8080

# Frontend setup (in new terminal)
cd talkfish2/frontend
nvm use 23
npm install

# The .env file already exists with:
#   VITE_DEEPGRAM_KEY=39020a5a9f544056acda6885aa224ec5504097ea
#   VITE_WS_URL=ws://localhost:8080/ws/feedback

# Start frontend
npm run dev
# Frontend runs on http://localhost:5173
```

**Important Notes:**
- Backend must be running before starting frontend (WebSocket connection)
- Requires Google Cloud credentials for Vertex AI (Gemini model)
- Set `GOOGLE_APPLICATION_CREDENTIALS` environment variable if needed

---

### SwipeShare

**Requirements:**
- Python 3.x
- Node.js 20
- Flutter & Dart
- Firebase CLI

**Setup:**

```bash
cd swipeshare

# 1. Backend setup
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

# Create .env file with required variables
# (See .gitignore for which files are needed but not tracked)

# 2. Firebase Functions setup
cd firebase/functions
nvm use 20
npm install
cd ../..

# 3. Flutter app setup
cd swipeshare_app
flutter pub get
flutter doctor  # Check for any issues

# Build and run
flutter run
cd ..
```

**Firebase Configuration:**
You'll need to set up:
- Firebase project credentials
- `ServiceAccountKey.json` (for backend)
- `google-services.json` (Android)
- `GoogleService-Info.plist` (iOS)
- `firebase_options.dart` (Flutter)

**Running Components:**

```bash
# Backend (FastAPI)
cd swipeshare
source .venv/bin/activate
fastapi dev  # Or uvicorn main:app

# Firebase Functions (local)
cd firebase/functions
npm run serve

# Flutter app
cd swipeshare_app
flutter run
```

---

## Verification Checklist

After installation, verify everything is working:

```bash
# Check versions
brew --version
git --version
python3.12 --version
node --version
java -version
flutter --version
code --version
firebase --version

# Check Docker
docker --version
docker ps  # Should work if Docker Desktop is running
```

---

## Troubleshooting

### VS Code extensions didn't install
1. Restart your terminal
2. Run: `bash install-vscode-extensions.sh`

### 'code' command not found
1. Open VS Code
2. Press `Cmd+Shift+P`
3. Type "shell command"
4. Select "Install 'code' command in PATH"

### nvm commands not found
Restart your terminal or run:
```bash
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
```

### Docker commands not working
1. Open Docker Desktop from Applications
2. Wait for it to fully start (whale icon in menu bar)
3. Try docker commands again

### Flutter doctor shows issues
Run `flutter doctor` and follow the suggested fixes for:
- Xcode (for iOS development)
- Android Studio/SDK (for Android development)
- CocoaPods (run `sudo gem install cocoapods`)

### Java version issues
```bash
# Ensure Java 21 is in PATH (default)
export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"

# Or add to ~/.zprofile permanently
echo 'export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"' >> ~/.zprofile

# To switch to Java 24:
export PATH="/opt/homebrew/opt/openjdk@24/bin:$PATH"
```

---

## Additional Resources

- **Homebrew**: https://brew.sh
- **nvm**: https://github.com/nvm-sh/nvm
- **Flutter**: https://docs.flutter.dev/get-started/install/macos
- **Firebase**: https://firebase.google.com/docs/cli
- **Docker**: https://docs.docker.com/desktop/install/mac-install/

---

## Summary of Tools Installed

| Tool | Version | Used By |
|------|---------|---------|
| Python | 3.12 | party-registration, swipeshare |
| Node.js | 20 | swipeshare (Firebase) |
| Node.js | 23 | medmatch2, talkfish2 |
| Java | 21 | General development |
| Java | 24 | talkfish2 |
| Flutter | Latest | swipeshare |
| Docker | Latest | party-registration (PostgreSQL + Node 22), medmatch2 (MongoDB), all projects |

---

**Questions or Issues?**

If you encounter any problems:
1. Check the Troubleshooting section above
2. Review the project's README files
3. Ensure all environment variables are set correctly
4. Check that required services (databases, Docker) are running
