#!/bin/bash

echo "=== Analyzing Conditional Logic Execution ==="
echo

# Function to check task execution
check_task_execution() {
    local pipelinerun=$1
    local taskname=$2
    
    echo "Checking $taskname in $pipelinerun:"
    
    # Check if task was executed
    if kubectl get taskrun -l tekton.dev/pipelineRun=$pipelinerun,tekton.dev/pipelineTask=$taskname &>/dev/null; then
        echo "  ✓ Task $taskname was executed"
        local status=$(kubectl get taskrun -l tekton.dev/pipelineRun=$pipelinerun,tekton.dev/pipelineTask=$taskname -o jsonpath='{.items[0].status.conditions[0].status}')
        echo "  Status: $status"
    else
        echo "  ✗ Task $taskname was skipped (conditions not met)"
    fi
    echo
}

# Analyze different pipeline runs
echo "=== Development Pipeline Analysis ==="
check_task_execution "conditional-dev-deployment" "deploy-dev"
check_task_execution "conditional-dev-deployment" "deploy-staging"
check_task_execution "conditional-dev-deployment" "deploy-prod"
check_task_execution "conditional-dev-deployment" "security-scan"

echo "=== Production Pipeline Analysis ==="
check_task_execution "conditional-prod-deployment" "deploy-dev"
check_task_execution "conditional-prod-deployment" "deploy-staging"
check_task_execution "conditional-prod-deployment" "deploy-prod"
check_task_execution "conditional-prod-deployment" "security-scan"

echo "=== Failed Production Pipeline Analysis ==="
check_task_execution "conditional-prod-fail" "deploy-prod"
check_task_execution "conditional-prod-fail" "security-scan"
