# Day-05: Git and GitHub

## 1. Git
Git is a Distributed Version Control System (DVCS) used to track changes in files and source code.

### Why do we use Git?
1. Version control
2. Change tracking
3. Collaboration
4. Code recovery
5. Maintain project history

## 2. GitHub
GitHub is a cloud-based platform used to store, manage and share Git repositories online.

### Why do we use GitHub?
1. Store projects online
2. Share code with developers
3. Collaborate with teams
4. Maintain project history
5. Backup project code online

## 3. Difference Between Git and GitHub

| Git | GitHub |
|---|---|
| Version control system | Online hosting platform |
| Installed on computer | Accessed through website |
| Tracks file changes | Hosts Git repositories |
| Works locally | Supports remote collaboration |
| Uses Git commands | Provides repository management |

## 4. Git Installation and Configuration

Check Git version:
```bash
git --version
```

Configure username:
```bash
git config --global user.name "Your Name"
```

Configure email:
```bash
git config --global user.email "your-email@gmail.com"
```

Verify configuration:
```bash
git config --global --list
```

**Note:** Git username and email configuration are normally done once per computer.

## 5. GitHub Repository
A repository is a storage location containing project files and their version history.

### Steps to create a GitHub repository
1. Open GitHub and sign in.
2. Click the + icon.
3. Select New Repository.
4. Enter the repository name.
5. Select Public or Private.
6. Click Create Repository.

## 6. Connect VS Code to GitHub

Open the project folder:
```bash
cd path-to-your-project
```

Initialize Git:
```bash
git init
```

Set the main branch:
```bash
git branch -M main
```

Connect the GitHub repository:
```bash
git remote add origin https://github.com/YOUR-USERNAME/MultiCloud-DevOPS.git
```

Verify remote connection:
```bash
git remote -v
```

## 7. Add, Commit and Push

Stage project files:
```bash
git add .
```

Commit project files:
```bash
git commit -m "Initial project upload"
```

Push project to GitHub:
```bash
git push -u origin main
```

The `-u` option establishes upstream tracking for future pushes.

## 8. Important Git Commands

| Command | Purpose |
|---|---|
| `git status` | Check current repository status |
| `git add .` | Stage all non-ignored changes |
| `git add filename` | Stage a specific file |
| `git commit -m "message"` | Save staged changes in Git history |
| `git push origin main` | Upload commits to GitHub |
| `git pull origin main` | Fetch and integrate remote changes |
| `git remote -v` | Check remote repository URLs |
| `git branch` | Display local branches |
| `git branch -M main` | Rename current branch to main |
| `git log --oneline` | Display short commit history |
| `git diff` | Display unstaged changes |
| `git diff --cached` | Display staged changes |
| `git diff --cached --stat` | Show staged change summary |
| `git clone URL` | Download a remote repository |
| `git config --global --list` | Display global Git settings |

## 9. What is .gitignore?
`.gitignore` is a special configuration file that tells Git which files and folders should normally be ignored.

Examples:
```gitignore
.env
*.log
.vscode/
```

Never upload passwords, API keys or other secrets to GitHub.

## 10. PowerShell Folder and File Management

Create a folder:
```powershell
New-Item -ItemType Directory -Force -Path "Day-05\Learn"
```

Create a file:
```powershell
New-Item -ItemType File -Force -Path "Day-05\Learn\Day-05-Notes.md"
```

Create multiple folders using an array and foreach:
```powershell
$folders = @(
    "Day-01\Learn",
    "Day-02\Learn",
    "Day-03\Learn"
)

foreach ($folder in $folders) {
    New-Item -ItemType Directory -Force -Path $folder
}
```

## 11. README.md

README.md is a documentation file used to explain a project.

```powershell
Set-Content README.md "# MultiCloud-DevOPS"
```

- `Set-Content` creates or replaces file content.
- `Add-Content` adds content at the end of a file.
- `Get-Content` displays file content.

## 12. Important Git Workflow

After connecting VS Code to GitHub, use these commands whenever you make changes:

```bash
git status
git add .
git commit -m "Your commit message"
git push origin main
```

## 13. Complete Project Workflow

1. Create the project folder.
2. Create a GitHub repository.
3. Initialize Git.
4. Set the main branch.
5. Create day-wise folders.
6. Create files inside the folders.
7. Create README.md.
8. Create .gitignore.
9. Verify the folder structure.
10. Connect the local repository to GitHub.
11. Stage project files.
12. Commit the changes.
13. Push the project to GitHub.
14. Verify uploaded files on GitHub.