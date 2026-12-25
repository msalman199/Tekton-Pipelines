#!/bin/bash

while true; do
  clear
  echo "=== Tekton Scaling Dashboard ==="
  echo "Timestamp: $(date)"
  echo
  
  echo "=== Active Pipeline Runs ==="
  kubectl get pipelineruns -n tekton-scaling-lab --no-headers | wc -l
  
  echo -e "\n=== Active Task Runs ==="
  kubectl get taskruns -n tekton-scaling-lab --no-headers | wc -l
  
  echo -e "\n=== Node Resource Usage ==="
  kubectl top nodes 2>/dev/null || echo "Metrics not available yet"
  
  echo -e "\n=== Pod Distribution ==="
  kubectl get pods -n tekton-scaling-lab -o wide --no-headers | awk '{print $7}' | sort | uniq -c
  
  echo -e "\n=== Pipeline Status Summary ==="
  kubectl get pipelineruns -n tekton-scaling-lab -o jsonpath='{range .items[*]}{.metadata.name}{": "}{.status.conditions[0].reason}{"\n"}{end}' 2>/dev/null
  
  echo -e "\nPress Ctrl+C to exit..."
  sleep 10
done
