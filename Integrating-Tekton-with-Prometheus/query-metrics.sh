#!/bin/bash

echo "=== Tekton Pipeline Metrics Analysis ==="
echo ""

echo "1. Accessing Prometheus at http://localhost:30000"
echo "2. Try these PromQL queries:"
echo ""

echo "Pipeline Run Duration:"
echo "tekton_pipelinerun_duration_seconds"
echo ""

echo "Pipeline Run Count by Status:"
echo "sum by (status) (tekton_pipelinerun_count)"
echo ""

echo "Task Run Duration:"
echo "tekton_taskrun_duration_seconds"
echo ""

echo "Average Pipeline Duration:"
echo "avg(tekton_pipelinerun_duration_seconds)"
echo ""

echo "Failed Pipeline Runs:"
echo "tekton_pipelinerun_count{status=\"Failed\"}"
echo ""

echo "Successful Pipeline Runs:"
echo "tekton_pipelinerun_count{status=\"Succeeded\"}"
echo ""

echo "=== Grafana Dashboard at http://localhost:30001 ==="
echo "Username: admin"
echo "Password: admin123"
