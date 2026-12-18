
#!/bin/bash

# ==========================================
# AUTOMATED BACKUP SOLUTION
# Backup using Bash, Rsync and GitHub
# ==========================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SOURCE_DIR="$SCRIPT_DIR/backup_source"
BACKUP_DIR="$SCRIPT_DIR/github_repo/backup_data"
LOG_FILE="$SCRIPT_DIR/backup.log"

REPO_DIR="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)"
BACKUP_RELATIVE_PATH="Problem_Statement_02/Automated_Backup/github_repo/backup_data"

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

log_message "Backup process started"

# Check source directory
if [ ! -d "$SOURCE_DIR" ]; then
    log_message "ERROR: Source directory does not exist"
    exit 1
fi

# Check Git repository
if [ -z "$REPO_DIR" ] || [ ! -d "$REPO_DIR/.git" ]; then
    log_message "ERROR: Git repository not found"
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Synchronize source files
if ! rsync -av --delete "$SOURCE_DIR/" "$BACKUP_DIR/"; then
    log_message "ERROR: File backup failed"
    exit 1
fi

# Stage backup changes in the main Git repository
if ! git -C "$REPO_DIR" add -- "$BACKUP_RELATIVE_PATH"; then
    log_message "ERROR: Git staging failed"
    exit 1
fi

# Commit only when backup files have changed
if ! git -C "$REPO_DIR" diff --cached --quiet -- "$BACKUP_RELATIVE_PATH"; then

    if ! git -C "$REPO_DIR" commit -m "Automated backup $(date '+%Y-%m-%d %H:%M:%S')" -- "$BACKUP_RELATIVE_PATH"; then
        log_message "ERROR: Git commit failed"
        exit 1
    fi

else
    log_message "No new backup changes detected"
fi

# Always attempt to push, including previously unpushed commits
if ! git -C "$REPO_DIR" push origin HEAD; then
    log_message "ERROR: GitHub upload failed"
    exit 1
fi

log_message "SUCCESS: Backup synchronized with GitHub"
log_message "Backup process completed"
