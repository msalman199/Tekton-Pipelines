#!/bin/bash

echo "=== Tekton Dashboard API Demo ==="
echo

echo "1. Dashboard Health Check:"
curl -s http://localhost:9097/health | jq . 2>/dev/null || curl -s http://localhost:9097/health
echo

echo "2. List Pipelines:"
curl -s http://localhost:9097/v1/namespaces/default/pipelines | jq . 2>/dev/null || curl -s http://localhost:9097/v1/namespaces/default/pipelines
echo

echo "3. List PipelineRuns:"
curl -s http://localhost:9097/v1/namespaces/default/pipelineruns | jq . 2>/dev/null || curl -s http://localhost:9097/v1/namespaces/default/pipelineruns
echo

echo "4. List Tasks:"
curl -s http://localhost:9097/v1/namespaces/default/tasks | jq . 2>/dev/null || curl -s http://localhost:9097/v1/namespaces/default/tasks
echo

echo "5. List TaskRuns:"
curl -s http://localhost:9097/v1/namespaces/default/taskruns | jq . 2>/dev/null || curl -s http://localhost:9097/v1/namespaces/default/taskruns
echo
