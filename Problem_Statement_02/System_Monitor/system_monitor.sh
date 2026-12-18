
#!/bin/bash

# ==================================================
# SYSTEM HEALTH MONITORING SCRIPT
# Operating System: Ubuntu / Linux
# ==================================================

# Log file
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="$SCRIPT_DIR/system.log"

# Define thresholds
CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80
PROCESS_THRESHOLD=300

# Logging function
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

# Start monitoring
log_message "System Health Monitor Started"

while true
do

    # ==================================================
    # 1. CPU USAGE
    # ==================================================

    read -r cpu user nice system idle iowait irq softirq steal _ < /proc/stat

    CPU_IDLE_1=$((idle + iowait))
    CPU_TOTAL_1=$((user + nice + system + idle + iowait + irq + softirq + steal))

    sleep 1

    read -r cpu user nice system idle iowait irq softirq steal _ < /proc/stat

    CPU_IDLE_2=$((idle + iowait))
    CPU_TOTAL_2=$((user + nice + system + idle + iowait + irq + softirq + steal))

    TOTAL_DIFF=$((CPU_TOTAL_2 - CPU_TOTAL_1))
    IDLE_DIFF=$((CPU_IDLE_2 - CPU_IDLE_1))

    if [ "$TOTAL_DIFF" -gt 0 ]; then
        CPU_USAGE=$((100 * (TOTAL_DIFF - IDLE_DIFF) / TOTAL_DIFF))
    else
        CPU_USAGE=0
    fi

    # ==================================================
    # 2. MEMORY USAGE
    # ==================================================

    MEMORY_USAGE=$(free | awk '/Mem:/ {
        printf "%.0f", (($2 - $7) / $2) * 100
    }')

    # ==================================================
    # 3. DISK USAGE
    # ==================================================

    DISK_USAGE=$(df -P / | awk 'NR==2 {
        gsub("%", "", $5);
        print $5
    }')

    # ==================================================
    # 4. RUNNING PROCESSES
    # ==================================================

    PROCESS_COUNT=$(ps -e --no-headers | wc -l)

    # ==================================================
    # 5. SYSTEM HEALTH REPORT
    # ==================================================

    echo ""
    echo "========== SYSTEM HEALTH REPORT =========="
    echo ""

    printf "%-20s : %s%%\n" "CPU Usage" "$CPU_USAGE"
    printf "%-20s : %s%%\n" "Memory Usage" "$MEMORY_USAGE"
    printf "%-20s : %s%%\n" "Disk Usage" "$DISK_USAGE"
    printf "%-20s : %s\n" "Running Processes" "$PROCESS_COUNT"


# ==================================================
# 6. ALERT REPORT
# ==================================================

echo ""
echo "========== ALERT REPORT =========="
echo ""

ALERT_FOUND=0

# CPU Alert
if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then

    echo "CPU Usage            : ${CPU_USAGE}%"
    echo "CPU usage exceeds the limit of ${CPU_THRESHOLD}%"
    echo ""

    log_message "ALERT: CPU Usage ${CPU_USAGE}% - Exceeds limit of ${CPU_THRESHOLD}%"

    ALERT_FOUND=1
fi

# Memory Alert
if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then

    echo "Memory Usage         : ${MEMORY_USAGE}%"
    echo "Memory usage exceeds the limit of ${MEMORY_THRESHOLD}%"
    echo ""

    log_message "ALERT: Memory Usage ${MEMORY_USAGE}% - Exceeds limit of ${MEMORY_THRESHOLD}%"

    ALERT_FOUND=1
fi

# Disk Alert
if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then

    echo "Disk Usage           : ${DISK_USAGE}%"
    echo "Disk usage exceeds the limit of ${DISK_THRESHOLD}%"
    echo ""

    log_message "ALERT: Disk Usage ${DISK_USAGE}% - Exceeds limit of ${DISK_THRESHOLD}%"

    ALERT_FOUND=1
fi

# Process Alert
if [ "$PROCESS_COUNT" -gt "$PROCESS_THRESHOLD" ]; then

    echo "Running Processes    : ${PROCESS_COUNT}"
    echo "Process count exceeds the limit of ${PROCESS_THRESHOLD}"
    echo ""

    log_message "ALERT: Running Processes ${PROCESS_COUNT} - Exceeds limit of ${PROCESS_THRESHOLD}"

    ALERT_FOUND=1
fi

# No Alert
if [ "$ALERT_FOUND" -eq 0 ]; then

    echo "No alerts. All metrics are within normal limits."

    log_message "No alerts. All metrics are within normal limits."
fi

echo "=========================================="

    # ==================================================
    # 7. SAVE SYSTEM METRICS TO LOG
    # ==================================================

    log_message "CPU Usage: ${CPU_USAGE}%"
    log_message "Memory Usage: ${MEMORY_USAGE}%"
    log_message "Disk Usage: ${DISK_USAGE}%"
    log_message "Running Processes: ${PROCESS_COUNT}"

    # ==================================================
    # 8. WAIT BEFORE NEXT MONITORING CYCLE
    # ==================================================

    echo ""
    echo "Next health check in 5 seconds..."

    sleep 5

done
