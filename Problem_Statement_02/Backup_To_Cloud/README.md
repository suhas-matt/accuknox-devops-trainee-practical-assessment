# Automated Backup to Cloud

## Overview
A Bash-based automated backup solution that uses Rsync to synchronize source files into a backup directory and Git to commit and push backup data to GitHub.

## Execution

```bash
chmod +x backup.sh
./backup.sh
```

## View Logs

```bash
cat backup.log
```

Source files are stored in `backup_source/`, and synchronized backup files are stored in `github_repo/backup_data/`.
