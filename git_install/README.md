# Git Installation Automation Script

A simple Bash automation script that checks whether Git is already installed on the system. If Git is not installed, the script automatically installs it based on the detected operating system.

The script supports Linux (Ubuntu/Debian) and macOS.

## Project Overview

This project demonstrates basic Linux shell scripting and automation concepts, including:

- Operating system detection using uname.
- Checking whether Git is already installed.
- Conditional statements (if, elif, else).
- Automatic Git installation.
- Error handling using set -e.
- Package management using APT and Homebrew.

## Supported Operating Systems
| Operating System | Package Manager | Installation Command |
|------------------|-----------------|----------------------|
| Ubuntu           | APT             | `sudo apt install -y git` |
| Debian           | APT             | `sudo apt install -y git` |
| macOS            | Homebrew        | `brew install git` |


Note: Other Linux distributions are not currently supported by this script.

### Prerequisites

Before executing the script, ensure the following requirements are met:

1. Bash shell must be available.
2. For Linux:
    - APT package manager must be available.
    - Sudo privileges are required.
3. For macOS:
    - Homebrew must be installed.
4. An active internet connection is required to download Git if it is not already installed.

### Project Structure
```text
git_install/
│
├── git_install.sh
└── README.md
```

## Installation and Usage
### Step 1: Clone the repository
```bash
git clone <your-github-repository-url>
```
### Step 2: Navigate to the project directory
```bash
cd install-git
```
### Step 3: Provide execute permissions
```bash
chmod +x install_git.sh
```
### Step 4: Execute the script
```bash
./install_git.sh
```

No command-line arguments are required.

## How the Script Works

The script follows these steps:

1. Checks whether Git is already installed using command -v git.
2. If Git is installed:
    - Displays a message.
    - Prints the installed Git version.
    - Skips installation.
3. If Git is not installed:
    - Identifies the operating system using uname.
    - For Linux, installs Git using APT.
    - For macOS, installs Git using Homebrew.

4. If the operating system is unsupported, displays an error message and exits.

## Verification Commands

After executing the script, use the following commands to verify whether Git is installed.

### 1. Check Git version (Linux/macOS)
```bash
git --version
```
Expected output:
```text
git version 2.x.x
```
### 2. Verify Git installation on Ubuntu/Debian

Using DPKG:
```bash
dpkg -l | grep -i git
```
To check only the Git package:

```bash
dpkg -s git
```

To display installed package information:
```bash
apt list --installed | grep -i git
```
### 3. Verify Git installation on RHEL/CentOS/Fedora

Using RPM:
```bash
rpm -qa | grep -i git
```

To check only the Git package:
```bash
rpm -q git
```

To display detailed package information:

```bash
rpm -qi git
```

Note: The current script uses APT for Linux, so the RPM commands are provided only as additional verification commands for RPM-based distributions.

### 4. Verify Git installation on macOS
```bash
brew list --versions git
```

To check the Git executable:

```bash
command -v git
```
## Sample Output
### Scenario 1: Git is already installed
```text
Checking whether Git is installed...
Git is already installed.
git version 2.43.0
Script execution completed.
```
### Scenario 2: Git is not installed
```text
Checking whether Git is installed...
Git is not installed. Starting installation...
Reading package lists...
Installing Git...
Script execution completed.
```
Actual installation output depends on the operating system and package manager.

Important Shell Scripting Concepts Used
| Command | Purpose |
|---|---|
| `#!/bin/bash` | Specifies Bash as the interpreter. |
| `set -e` | Exits when a command fails in applicable contexts. |
| `uname` | Identifies the operating system. |
| `command -v git` | Checks whether Git is available in PATH. |
| `if / elif / else` | Implements conditional execution. |
| `sudo apt install -y git` | Installs Git on Ubuntu/Debian. |
| `brew install git` | Installs Git on macOS. |
| `exit 1` | Exits with an error status. |

## Future Improvements

The project can be enhanced with the following features:
  - Add support for RHEL, CentOS and Fedora using YUM/DNF.
  - Add support for Arch Linux using Pacman.
  - Add logging functionality to capture installation details.
  - Add better error handling.
  - Add Git version checking and updating functionality.

## Author
### Rajesh
  - Project: Git Installation Automation
  - Version: v0.0.1
  - Language: Bash / Shell Scripting
