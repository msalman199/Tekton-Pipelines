#!/bin/bash

echo "=== Tekton Dashboard Monitoring ==="
echo "Dashboard URL: http://localhost:9097"
echo

echo "1. Cluster Information:"
kubectl cluster-info
echo

echo "2. Tekton Components Status:"
kubectl get pods -n tekton-pipelines
echo

echo "3. Available Pipelines:"
kubectl get pipelines
echo

echo "4. Recent Pipeline Runs:"
kubectl get pipelineruns --sort-by=.metadata.creationTimestamp
echo

echo "5. Task Runs Status:"
kubectl get taskruns --sort-by=.metadata.creationTimestamp
echo

echo "6. Dashboard Service Status:"
kubectl get svc -n tekton-pipelines | grep dashboard
echo

echo "7. Dashboard Endpoints:"
echo "  - Main Dashboard: http://localhost:9097"
echo "  - API Health: http://localhost:9097/health"
echo "  - Pipelines API: http://localhost:9097/v1/namespaces/default/pipelines"
echo "  - PipelineRuns API: http://localhost:9097/v1/namespaces/default/pipelineruns"
echo
