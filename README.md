# Wazuh Docker Listener Virtual Environment Setup

This project provides an automated bash script (`setup_wazuh_docker_venv.sh`) to set up a dedicated Python 3 virtual environment for the Wazuh Docker Listener module. It resolves dependency issues with `wodles/docker` by isolating its environment and updating the module's execution path.

## Overview

The default configuration of the Wazuh Docker Listener (`DockerListener`) might conflict with system-wide Python environments or fail due to missing dependencies on modern Linux distributions where externally managed Python environments are enforced. 

This script addresses these issues by performing the following actions:
1. **Dependency Check & Installation**: Verifies if `python3` and `ensurepip` (required for `venv`) are installed. If missing, it attempts to install them automatically using `apt-get`, `dnf`, or `yum`.
2. **Environment Cleanup**: Removes any existing or broken virtual environments located at `/var/ossec/wodles/docker/venv` to ensure a clean state.
3. **Environment Creation**: Creates a fresh Python 3 virtual environment in the Wazuh Docker wodle directory (`/var/ossec/wodles/docker/venv`).
4. **Pip Upgrade**: Upgrades the `pip` package manager inside the newly created virtual environment to the latest version.
5. **Shebang Modification**: Updates the shebang (first line) of the `/var/ossec/wodles/docker/DockerListener` script to point to the newly created virtual environment (`#!/var/ossec/wodles/docker/venv/bin/python3`), safely diverting it from the system-wide Python interpreter.

## Prerequisites

- Operating System: Bash-compatible Linux distributions (e.g., Debian, Ubuntu, RHEL, CentOS, Fedora).
- Privileges: Execute permissions on the script and `sudo` access (the script modifies files inside `/var/ossec/`).
- Wazuh: Assumes Wazuh Manager or Agent is installed with the Docker Listener module present at `/var/ossec/wodles/docker/`.

## Usage

1. Clone or download the script to your system.
2. Grant execution permissions to the script:
   ```bash
   chmod +x setup_wazuh_docker_venv.sh
   ```
3. Run the script:
   ```bash
   ./setup_wazuh_docker_venv.sh
   ```
4. Follow the terminal outputs to monitor the setup progress.

## Troubleshooting

- **Package Manager Not Detected**: If your package manager is not `apt`, `dnf`, or `yum`, you will need to manually install `python3` and `python3-venv` packages before running the script.
- **DockerListener File Not Found**: The script expects the Docker Listener to exist at `/var/ossec/wodles/docker/DockerListener`. If your Wazuh setup uses a distinct path, you will need to manually modify the `WORK_DIR` variable within the script.
