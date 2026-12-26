#!/bin/bash

# Pipeline monitoring script
LOG_FILE="logs/pipeline-$(date +%Y%m%d-%H%M%S).log"
mkdir -p logs

echo "Starting pipeline monitoring..."
echo "Log file: $LOG_FILE"

# Function to log with timestamp
log_with_timestamp() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# Monitor pipeline execution
log_with_timestamp "Pipeline monitoring started"
log_with_timestamp "Executing pipeline with logging..."

# Run pipeline with logging
./run_pipeline.sh 2>&1 | while IFS= read -r line; do
    log_with_timestamp "$line"
done

log_with_timestamp "Pipeline monitoring completed"

# Display pipeline summary
echo ""
echo "=== PIPELINE SUMMARY ==="
echo "Log file location: $LOG_FILE"
echo "Pipeline artifacts:"
ls -la build/ 2>/dev/null || echo "No build artifacts found"
echo ""
echo "Recent log entries:"
tail -10 "$LOG_FILE"
