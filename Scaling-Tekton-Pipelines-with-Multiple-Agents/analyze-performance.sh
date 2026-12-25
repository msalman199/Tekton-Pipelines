#!/bin/bash

echo "=== Pipeline Run Performance Analysis ==="
echo "Pipeline Runs Summary:"
kubectl get pipelineruns -n tekton-scaling-lab -o custom-columns=NAME:.metadata.name,STATUS:.status.conditions[0].reason,START:.status.startTime,COMPLETION:.status.completionTime

echo -e "\n=== Task Distribution Analysis ==="
echo "Task Runs by Node:"
kubectl get taskruns -n tekton-scaling-lab -o custom-columns=NAME:.metadata.name,NODE:.status.podName --no-headers | while read name pod; do
  if [ ! -z "$pod" ]; then
    node=$(kubectl get pod $pod -n tekton-scaling-lab -o jsonpath='{.spec.nodeName}' 2>/dev/null)
    echo "$name -> $node"
  fi
done

echo -e "\n=== Resource Utilization Summary ==="
kubectl top nodes

echo -e "\n=== Agent Group Distribution ==="
for group in agent-1 agent-2 agent-3; do
  echo "Tasks on $group:"
  kubectl get pods -n tekton-scaling-lab -o wide | grep $group | wc -l
done

echo -e "\n=== Pipeline Execution Times ==="
kubectl get pipelineruns -n tekton-scaling-lab -o json | jq -r '.items[] | select(.status.completionTime != null) | "\(.metadata.name): \((.status.completionTime | fromdateiso8601) - (.status.startTime | fromdateiso8601)) seconds"'
