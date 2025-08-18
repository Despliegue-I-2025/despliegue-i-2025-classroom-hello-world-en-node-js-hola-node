# Hello World Node.js Server

A simple Node.js HTTP server that detects different browsers and provides personalized welcome messages.

## Features

- Browser detection based on User-Agent headers
- Personalized messages for Chrome, Firefox, Safari, and Edge users
- Containerized with Docker for easy deployment
- Health checks and security best practices

## Browser Detection

The server provides different welcome messages based on the visiting browser:
- **Chrome**: "Hola chromneano, bienvenido a nuestro servidor!"
- **Firefox**: "Bienvenido a nuestro servidor usuario Zorro!"
- **Safari**: "Bienvenido navegador!"
- **Edge**: "Hola Borde llgaste a nuestro servidor!"
- **Other browsers**: "Hello World!"

## Prerequisites

### Option 1: Podman (Recommended - Modern Standard)
- Podman Desktop or CLI
- **WSL2 enabled** (required for Windows containerization)
- **Hyper-V enabled** (required for WSL2)
- **100% Docker-compatible commands**
- **Active development and support**
- **Better security model**

### Option 2: Docker Desktop (Alternative)
- Docker Desktop for Windows
- **WSL2 enabled** (required)
- **Hyper-V enabled** (required)
- **Full Docker ecosystem**

### Option 3: Local Node.js
- Node.js 14.0.0 or higher
- npm or yarn package manager

## Quick Start with Podman

### Option 1: Podman (Recommended - Modern Standard)
```powershell
# 1. Enable WSL2 and Hyper-V (required for Windows containerization)
# 2. Install Podman Desktop from: https://podman-desktop.io/
# 3. Choose WSL2 as virtualization provider during setup
# 4. Use Docker-compatible commands

# Build your container
podman build -t hello-world-server .

# Run your container
podman run -p 3000:3000 hello-world-server

# List running containers
podman ps

# Stop container
podman stop <container-id>
```

### Option 2: Podman Compose
```powershell
# Install podman-compose for docker-compose compatibility
pip install podman-compose

# Use your existing docker-compose.yml
podman-compose up --build

# Run in background
podman-compose up -d

# Stop the service
podman-compose down
```

### Option 3: Docker Commands (Podman Alias)
```powershell
# Podman can alias Docker commands
# Set alias: Set-Alias docker podman

# Then use Docker commands normally
docker build -t hello-world-server .
docker run -p 3000:3000 hello-world-server
```

## Local Development

```bash
# Install dependencies (if any)
npm install

# Start the server
npm start

# Or run directly
node server.js
```

## Installation Guide for Podman

### Step 1: Enable WSL2 and Hyper-V (Required)
```powershell
# Run as Administrator in PowerShell
# Enable WSL
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart

# Enable Virtual Machine Platform (required for WSL2)
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart

# Enable Hyper-V (required for WSL2)
dism.exe /online /enable-feature /featurename:Microsoft-Hyper-V /all /norestart

# IMPORTANT: Restart your computer after these commands
```

### Step 2: Install Podman Desktop
1. **Download** from: https://podman-desktop.io/
2. **Run installer** as Administrator
3. **Choose WSL2** as virtualization provider during setup
4. **Follow setup wizard** - includes all necessary components

### Step 2: Alternative - Podman CLI Only
```powershell
# Using Chocolatey (if you have it)
choco install podman

# Using Scoop (if you have it)
scoop install podman

# Manual installation from: https://podman.io/getting-started/installation
```

### Step 3: Verify Installation
```powershell
# Check Podman version
podman --version

# Check if Podman is working
podman info

# List available images (should be empty initially)
podman images
```

## Access the Application

Once running, open your browser and navigate to:
- **Local**: http://localhost:3000
- **Docker**: http://localhost:3000

## Docker Configuration

### Dockerfile Features
- Multi-stage build for optimization
- Alpine Linux base for smaller image size
- Non-root user for security
- Health checks for monitoring
- Production-ready configuration

### Environment Variables
- `PORT`: Server port (default: 3000)
- `NODE_ENV`: Environment mode (default: production)

## Troubleshooting

### Why WSL2 + Hyper-V is the Right Choice
- **Modern standard** - this is where Windows containerization is heading
- **Better performance** - native Windows integration
- **Future-proof** - most tools expect this configuration
- **Easier setup** - no workarounds or deprecated solutions
- **Better compatibility** - works with all modern container tools

### Alternative Container Solutions
- **Podman + WSL2**: Modern, Docker-compatible, recommended
- **Docker Desktop + WSL2**: Full Docker ecosystem
- **Docker Toolbox**: Deprecated, no longer supported

## Project Structure

```
├── server.js          # Main server application
├── package.json       # Project dependencies and scripts
├── Dockerfile         # Docker container configuration
├── docker-compose.yml # Docker Compose configuration
├── .dockerignore      # Docker build exclusions
└── README.md          # This file
```

## Author

Gabriel Osemberg

## License

MIT
