# Day-01: DevOps Tools and Installation

## 1. Git – Version Control System

Git is a version control system used to track changes, manage projects, and collaborate with developers.

### Git Commands

| Command | Purpose |
|---|---|
| `git --version` | Checks the installed Git version |
| `where.exe git` | Finds the location of Git executable in Windows |
| `winget search Git.Git` | Searches for Git packages in Winget |
| `winget show --id Git.Git` | Displays Git package information |
| `winget upgrade --id Git.Git -e` | Updates Git |
| `winget install --id Git.Git -e` | Installs Git |

## 2. Winget – Windows Package Manager

Winget is a command-line tool used to search, install, and update applications in Windows.

## 3. Python Installation

### Python Commands

1. `winget search Python.Python` – Searches for Python packages.
2. `winget install Python.Python.3.15` – Installs the specified Python package, if available.
3. `python --version` – Checks Python version.
4. `pip --version` – Checks pip version.
5. `py --list` – Lists installed Python versions.

## 4. Microsoft Azure CLI

Azure CLI is a command-line tool used to manage Microsoft Azure resources.

### Installation Commands

1. `winget search Microsoft.AzureCLI`
2. `winget install --id Microsoft.AzureCLI -e`
3. `az --version` – Checks Azure CLI version.

## 5. AWS CLI

AWS CLI (Amazon Web Services Command Line Interface) is used to manage AWS services through commands.

### Installation Commands

1. `winget search Amazon.AWSCLI`
2. `winget install --id Amazon.AWSCLI -e`
3. `aws --version` – Checks AWS CLI version.

## 6. GCP – Google Cloud Platform

Google Cloud SDK provides command-line tools to interact with Google Cloud services.

### Installation Commands

1. `winget search Google.CloudSDK`
2. `winget install --id Google.CloudSDK -e`
3. `gcloud --version` – Checks Google Cloud SDK version.

---

## Day-01 Learning Summary

- Introduction to Git and Version Control.
- Introduction to Winget.
- Installing and checking Python.
- Introduction to Azure CLI.
- Introduction to AWS CLI.
- Introduction to Google Cloud SDK.

**Practice:** Execute the installation and version-checking commands in VS Code PowerShell.