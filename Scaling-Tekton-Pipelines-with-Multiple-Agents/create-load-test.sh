#!/bin/bash

for i in {1..5}; do
  cat << YAML > load-test-run-${i}.yaml
apiVersion: tekton.dev/v1beta1
kind: PipelineRun
metadata:
  name: load-test-run-${i}
  namespace: tekton-scaling-lab
spec:
  serviceAccountName: pipeline-runner
  pipelineRef:
    name: resource-aware-pipeline
  workspaces:
  - name: shared-workspace
    persistentVolumeClaim:
      claimName: shared-pvc
YAML

  kubectl apply -f load-test-run-${i}.yaml
  echo "Created pipeline run ${i}"
  sleep 5
done
