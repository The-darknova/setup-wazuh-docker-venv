#!/bin/bash

# Define the target paths
WORK_DIR="/var/ossec/wodles/docker"
VENV_DIR="$WORK_DIR/venv"
TARGET_FILE="$WORK_DIR/DockerListener"
NEW_SHEBANG="#!$VENV_DIR/bin/python3"

# 1. Smarter check for Python 3 and ensurepip (which venv requires)
if ! command -v python3 &> /dev/null || ! python3 -c "import ensurepip" &> /dev/null; then
    echo "The complete venv module (ensurepip) is missing. Attempting to install..."
    
    if command -v apt-get &> /dev/null; then
        # Debian/Ubuntu based systems
        sudo apt-get update
        sudo apt-get install -y python3 python3-venv
    elif command -v dnf &> /dev/null; then
        sudo dnf install -y python3
    elif command -v yum &> /dev/null; then
        sudo yum install -y python3
    else
        echo "Error: Could not detect your package manager. Please install python3-venv manually."
        exit 1
    fi
else
    echo "Python 3 and venv dependencies are fully installed."
fi

# 2. Clean up any broken virtual environments from previous runs
if [ -d "$VENV_DIR" ]; then
    echo "Cleaning up old or broken virtual environment directory..."
    sudo rm -rf "$VENV_DIR"
fi

# 3. Create the virtual environment
echo "Creating virtual environment at $VENV_DIR..."
sudo python3 -m venv "$VENV_DIR"

# Verify creation succeeded before proceeding
if [ ! -f "$VENV_DIR/bin/python3" ]; then
    echo "Error: Virtual environment creation failed. Please check the logs above."
    exit 1
fi

# 4. Upgrade pip inside the virtual environment
echo "Upgrading pip in the new virtual environment..."
sudo "$VENV_DIR/bin/python3" -m pip install --upgrade pip

# 5. Replace the shebang in DockerListener
if [ -f "$TARGET_FILE" ]; then
    echo "Updating shebang in $TARGET_FILE..."
    sudo sed -i "1s|^#!/usr/bin/env python3.*|$NEW_SHEBANG|" "$TARGET_FILE"
    echo "Done! The script is successfully configured."
else
    echo "Error: $TARGET_FILE does not exist. Please check the file path."
fi