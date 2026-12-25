#!/bin/bash

echo "=== Tekton Scaling Troubleshooting ==="

echo "1. Checking Tekton Pipeline Controller Status..."
kubectl get pods -n tekton-pipelines
echo

echo "2. Checking Node Labels and Availability..."
kubectl get nodes --show-labels
echo

echo "3. Checking Failed Pipeline Runs..."
kubectl get pipelineruns -n tekton-scaling-lab | grep -E "(Failed|Error)"
echo

echo "4. Checking Resource Constraints..."
kubectl describe nodes | grep -A 5 "Allocated resources"
echo

echo "5. Checking Pending Pods..."
kubectl get pods -n tekton-scaling-lab | grep Pending
echo

echo "6. Checking Events for Issues..."
kubectl get events -n tekton-scaling-lab --sort-by='.lastTimestamp' | tail -10
echo

echo "7. Checking PVC Status..."
kubectl get pvc -n tekton-scaling-lab
echo

echo "=== Troubleshooting Complete ==="
