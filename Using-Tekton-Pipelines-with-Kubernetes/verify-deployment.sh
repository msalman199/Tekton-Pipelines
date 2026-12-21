#!/bin/bash

echo "=== Tekton Pipeline Verification ==="

# Check Tekton components
echo "1. Checking Tekton components..."
kubectl get pods -n tekton-pipelines

# Check pipeline resources
echo "2. Checking pipeline resources..."
kubectl get pipelines
kubectl get tasks

# Check pipeline runs
echo "3. Checking pipeline runs..."
tkn pipelinerun list

# Check deployed applications
echo "4. Checking deployed applications..."
kubectl get deployments
kubectl get services
kubectl get hpa

# Check application health
echo "5. Checking application health..."
kubectl get pods -l app=tekton-enhanced-app

# Test service connectivity
echo "6. Testing service connectivity..."
SERVICE_PORT=$(kubectl get service tekton-enhanced-app-service -o jsonpath='{.spec.ports[0].nodePort}' 2>/dev/null)
MINIKUBE_IP=$(minikube ip 2>/dev/null)

if [ ! -z "$SERVICE_PORT" ] && [ ! -z "$MINIKUBE_IP" ]; then
    echo "Service URL: http://$MINIKUBE_IP:$SERVICE_PORT"
    if command -v curl &> /dev/null; then
        echo "HTTP Response:"
        curl -s -o /dev/null -w "%{http_code}" http://$MINIKUBE_IP:$SERVICE_PORT
        echo ""
    fi
else
    echo "Service not found or not accessible"
fi

echo "=== Verification Complete ==="
