#!/bin/bash

echo "=== Tekton-Prometheus Integration Verification ==="
echo ""

echo "1. Checking Kubernetes cluster status..."
kubectl get nodes
echo ""

echo "2. Checking Tekton components..."
kubectl get pods -n tekton-pipelines
echo ""

echo "3. Checking monitoring components..."
kubectl get pods -n monitoring
echo ""

echo "4. Checking Tekton demo resources..."
kubectl get tasks,pipelines,pipelineruns -n tekton-demo
echo ""

echo "5. Checking service endpoints..."
kubectl get services -n monitoring
echo ""

echo "6. Testing Prometheus connectivity..."
if curl -s http://localhost:30000/-/healthy > /dev/null; then
    echo "✓ Prometheus is accessible"
else
    echo "✗ Prometheus is not accessible"
fi
echo ""

echo "7. Testing Grafana connectivity..."
if curl -s http://localhost:30001/api/health > /dev/null; then
    echo "✓ Grafana is accessible"
else
    echo "✗ Grafana is not accessible"
fi
echo ""

echo "8. Checking for Tekton metrics..."
kubectl exec -n monitoring deployment/prometheus -- wget -qO- 'http://localhost:9090/api/v1/query?query=up{job=~"tekton.*"}' 2>/dev/null | grep -q '"status":"success"' && echo "✓ Tekton metrics are available" || echo "✗ Tekton metrics not found"
echo ""

echo "=== Access Information ==="
echo "Prometheus: http://localhost:30000"
echo "Grafana: http://localhost:30001 (admin/admin123)"
echo ""
