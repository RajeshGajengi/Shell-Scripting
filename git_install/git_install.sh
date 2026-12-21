#!/bin/bash

set -e

# ==============================================================================
# Script Name   : install_git.sh
# Description   : This script checks the operating system and installs Git.
#                 It supports Linux and macOS systems.
#
# Author        : Rajesh
# Version       : v0.0.1
#
# Supported OS  :
#   - Linux
#   - macOS (Darwin)
#
# Usage         :
#   ./install_git.sh
#
# Arguments     :
#   None
#
# Requirements  :
#   - Bash shell
#   - apt package manager for Linux
#   - Homebrew (brew) for macOS
#   - Appropriate privileges to install packages
#
# What this script does:
#   1. Identifies the operating system using uname.
#   2. If the system is Linux, installs Git using apt.
#   3. If the system is macOS, installs Git using Homebrew.
#   4. If the operating system is unsupported, it skips installation.
#
# ==============================================================================

echo "Checking whether Git is installed..."

if command -v git &> /dev/null
then
    echo "Git is already installed."
    git --version
else
    echo "Git is not installed. Starting installation..."

    if [ "$(uname)" == "Linux" ]
    then
        sudo apt install -y git

    elif [ "$(uname)" == "Darwin" ]
    then
        brew install git

    else
        echo "Unsupported operating system."
        exit 1
    fi
fi

echo "Script execution completed."
