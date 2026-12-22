#!/bin/bash

echo "=== Pipeline Run Logs ==="

# Get the latest pipeline run
LATEST_RUN=$(kubectl get pipelineruns --sort-by=.metadata.creationTimestamp -o jsonpath='{.items[-1].metadata.name}')
echo "Viewing logs for Pipeline Run: $LATEST_RUN"
echo

# Get task runs for this pipeline run
TASK_RUNS=$(kubectl get taskruns -l tekton.dev/pipelineRun=$LATEST_RUN -o jsonpath='{.items[*].metadata.name}')

for TASK_RUN in $TASK_RUNS; do
    echo "=== Task Run: $TASK_RUN ==="
    kubectl logs -l tekton.dev/taskRun=$TASK_RUN --all-containers=true
    echo
done
