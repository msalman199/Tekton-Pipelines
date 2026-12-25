#!/bin/bash

echo "Cleaning up Tekton Scaling Lab resources..."

# Delete pipeline runs
kubectl delete pipelineruns --all -n tekton-scaling-lab

# Delete task runs
kubectl delete taskruns --all -n tekton-scaling-lab

# Wait for cleanup
sleep 10

# Delete custom resources
kubectl delete -f multi-agent-pipeline.yaml
kubectl delete -f parallel-pipeline.yaml
kubectl delete -f resource-aware-pipeline.yaml
kubectl delete -f priority-pipeline.yaml

kubectl delete -f task-agent-1.yaml
kubectl delete -f task-agent-2.yaml
kubectl delete -f task-agent-3.yaml
kubectl delete -f load-balanced-task.yaml
kubectl delete -f optimized-task.yaml

kubectl delete -f shared-storage.yaml
kubectl delete -f service-account.yaml
kubectl delete -f priority-classes.yaml

# Delete namespace
kubectl delete namespace tekton-scaling-lab

echo "Cleanup completed!"
