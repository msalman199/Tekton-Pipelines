#!/bin/bash

echo "=== Node Resource Usage ==="
kubectl top nodes

echo -e "\n=== Pod Distribution Across Nodes ==="
kubectl get pods -n tekton-scaling-lab -o wide

echo -e "\n=== Pipeline Run Status ==="
kubectl get pipelineruns -n tekton-scaling-lab

echo -e "\n=== Task Run Status ==="
kubectl get taskruns -n tekton-scaling-lab

echo -e "\n=== Detailed Pod Resource Usage ==="
kubectl top pods -n tekton-scaling-lab
