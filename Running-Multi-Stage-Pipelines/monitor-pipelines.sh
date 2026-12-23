#!/bin/bash
echo "Pipeline Monitoring Dashboard"
echo "============================"
echo "Active Pipeline Runs:"
tkn pipelinerun list | grep -E "(Running|Pending)"
echo ""
echo "Recent Completions:"
tkn pipelinerun list | head -5
echo ""
echo "Resource Usage:"
kubectl top pods -l app.kubernetes.io/part-of=tekton-pipelines 2>/dev/null || echo "Metrics not available"
