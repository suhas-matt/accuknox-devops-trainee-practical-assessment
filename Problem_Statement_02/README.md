# Problem Statement 02: Linux System Monitoring and Automated Backup

## 1. Overview

This project implements two Linux automation solutions using Bash scripting:

1. Linux System Health Monitoring
2. Automated Backup Solution

Both scripts automate routine system administration tasks and maintain log files for monitoring and verification.

## 2. Technologies Used

- Bash Shell Scripting
- Linux / Ubuntu
- Git and GitHub
- Rsync
- Linux system utilities

---

# Task 1: Linux System Health Monitoring

## 3. Objective

Monitor important Linux system resources and generate alerts when resource usage exceeds configured thresholds.

## 4. Features

The `system_monitor.sh` script monitors:

- CPU Usage
- Memory Usage
- Disk Usage
- Number of Running Processes

It also:

- Compares resource usage against configurable thresholds.
- Displays a System Health Report.
- Displays an Alert Report when thresholds are exceeded.
- Records monitoring results and alerts in a log file.

## 5. Execution

Run the script:

```bash
chmod +x System_Monitor/system_monitor.sh
./System_Monitor/system_monitor.sh
```

View the log:

```bash
cat System_Monitor/system.log
```

---

# Task 2: Automated Backup Solution

## 6. Objective

Automate the backup of files from a source directory to a backup repository and upload changes to GitHub.

## 7. Features

The `backup.sh` script:

1. Checks whether the source directory exists.
2. Verifies the Git repository.
3. Creates the backup directory if necessary.
4. Uses Rsync to copy files from the source directory.
5. Detects changes in backed-up files.
6. Commits modified files to Git.
7. Pushes changes to GitHub.
8. Records success and failure messages in a log file.

The `--delete` option in Rsync ensures that files removed from the source are also removed from the backup destination.

## 8. Execution

Run the script:

```bash
chmod +x Automated_Backup/backup.sh
./Automated_Backup/backup.sh
```

View the backup log:

```bash
cat Automated_Backup/backup.log
```

## 9. Project Structure

```text
Problem_Statement_02/
├── README.md
├── System_Monitor/
│   ├── system_monitor.sh
│   └── system.log
└── Automated_Backup/
    ├── backup.sh
    ├── backup.log
    ├── backup_source/
    │   ├── project.txt
    │   └── test.txt
    └── github_repo/
        └── backup_data/
            ├── project.txt
            └── test.txt
```

## 10. Conclusion

Both Bash automation tasks were implemented and tested on Ubuntu Linux.

The system monitoring script provides resource usage information and threshold-based alerts. The automated backup script synchronizes files using Rsync and uploads changes to GitHub using Git.

These solutions demonstrate practical Linux administration, shell scripting, resource monitoring, file synchronization, logging, and Git automation skills.
