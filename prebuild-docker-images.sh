#!/bin/bash

# Pre-build Docker Images Script
# This script pre-pulls base Docker images to speed up Dev Container builds

set -e

echo "======================================"
echo "Pre-pulling Docker Images"
echo "======================================"
echo ""
echo "This will download base Docker images to make Dev Container builds faster."
echo "This may take 5-10 minutes depending on your internet connection."
echo ""

# Function to check if Docker is running
check_docker() {
    if ! docker info > /dev/null 2>&1; then
        echo "ERROR: Docker is not running"
        echo "Please start Docker Desktop and try again"
        exit 1
    fi
}

# Check Docker
check_docker

# Pull party-registration base image
echo ">>> Pulling Python 3.12 image (for party-registration)..."
docker pull python:3.12-slim

# Pull Node.js images
echo ">>> Pulling Node.js 20 image (for swipeshare Firebase)..."
docker pull node:20-alpine

echo ">>> Pulling Node.js 22 image (for party-registration frontend)..."
docker pull node:22-alpine

echo ">>> Pulling Node.js 23 image (for medmatch2, talkfish2)..."
docker pull node:23-alpine

# Pull PostgreSQL image
echo ">>> Pulling PostgreSQL image (for party-registration)..."
docker pull postgres:latest

# Pull MongoDB image (if needed)
echo ">>> Pulling MongoDB image (for medmatch2)..."
docker pull mongo:latest

echo ""
echo "======================================"
echo "Docker Images Pre-pulled!"
echo "======================================"
echo ""
echo "Downloaded images:"
docker images --format "table {{.Repository}}\t{{.Tag}}\t{{.Size}}" | grep -E "python|node|postgres|mongo"
echo ""
echo "When you open party-registration in a Dev Container, it will build much faster!"
