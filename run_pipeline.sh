#!/bin/bash

# Pipeline execution simulator
echo "=== PIPELINE EXECUTION STARTED ==="
echo "Timestamp: $(date)"
echo "Project: my-first-pipeline"
echo ""

# Function to run a job
run_job() {
    local job_name=$1
    local stage=$2
    local script_commands=$3
    
    echo "--- Running Job: $job_name (Stage: $stage) ---"
    echo "Job started at: $(date)"
    
    # Execute the script commands
    eval "$script_commands"
    local exit_code=$?
    
    if [ $exit_code -eq 0 ]; then
        echo "✓ Job '$job_name' completed successfully"
    else
        echo "✗ Job '$job_name' failed with exit code $exit_code"
        return $exit_code
    fi
    
    echo "Job finished at: $(date)"
    echo ""
    return 0
}

# Set environment variables
export PROJECT_NAME="my-first-pipeline"
export BUILD_VERSION="1.0.0"
export LOG_LEVEL="info"
export CI_COMMIT_REF_NAME="main"
export CI_COMMIT_MESSAGE="Initial pipeline setup"

# Execute before_script
echo "=== BEFORE SCRIPT ==="
echo "Starting pipeline execution for $PROJECT_NAME"
echo "Build version: $BUILD_VERSION"
date
echo ""

# Stage 1: Prepare
echo "=== STAGE: PREPARE ==="

# Run hello_world job
run_job "hello_world" "prepare" '
echo "Hello, World! This is my first pipeline job."
echo "Current directory: $(pwd)"
echo "Current user: $(whoami)"
echo "System information:"
uname -a
echo "Available disk space:"
df -h | head -5
echo "Memory information:"
free -h
'

# Run prepare_environment job
run_job "prepare_environment" "prepare" '
echo "Preparing build environment..."
mkdir -p build
mkdir -p artifacts
echo "Environment preparation completed"
'

# Stage 2: Build
echo "=== STAGE: BUILD ==="

run_job "build_application" "build" '
echo "Building application..."
echo "Compiling source code..."
sleep 2
echo "Build completed successfully" > build/build-status.txt
echo "Build artifacts created"
'

# Stage 3: Test
echo "=== STAGE: TEST ==="

run_job "run_tests" "test" '
echo "Running automated tests..."
echo "Executing unit tests..."
sleep 3
echo "All tests passed successfully"
echo "Test results: PASSED" > build/test-results.txt
'

# Stage 4: Deploy
echo "=== STAGE: DEPLOY ==="

run_job "deploy_application" "deploy" '
echo "Deploying application..."
echo "Checking build status..."
cat build/build-status.txt
echo "Checking test results..."
cat build/test-results.txt
echo "Deployment completed successfully"
echo "Application is now live!"
'

# Execute after_script
echo "=== AFTER SCRIPT ==="
echo "Job completed at $(date)"
echo "Cleaning up temporary files..."
echo ""

echo "=== PIPELINE EXECUTION COMPLETED ==="
echo "All stages completed successfully!"
echo "Pipeline finished at: $(date)"
