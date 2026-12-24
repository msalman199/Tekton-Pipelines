# Tekton-Prometheus Integration Troubleshooting

## Common Issues and Solutions

### 1. Prometheus not scraping Tekton metrics
**Problem**: No Tekton metrics visible in Prometheus
**Solution**: 
- Check if Tekton controller has metrics enabled
- Verify RBAC permissions for Prometheus
- Check Prometheus configuration

### 2. Grafana cannot connect to Prometheus
**Problem**: Grafana shows "Data source not found"
**Solution**:
- Verify Prometheus service is running
- Check service names and ports in configuration
- Ensure both services are in the same namespace or accessible

### 3. Pipeline runs not generating metrics
**Problem**: No pipeline metrics despite running pipelines
**Solution**:
- Ensure observability is configured in Tekton
- Check if pipeline runs are completing successfully
- Verify metrics backend is set to prometheus

### 4. Services not accessible via NodePort
**Problem**: Cannot access Prometheus/Grafana via browser
**Solution**:
- Check if kind cluster port mappings are correct
- Verify services are using correct NodePort values
- Ensure firewall allows traffic on specified ports

## Diagnostic Commands

# Check Tekton controller configuration
kubectl get configmap config-observability -n tekton-pipelines -o yaml

# Check Prometheus targets
kubectl exec -n monitoring deployment/prometheus -- wget -qO- http://localhost:9090/api/v1/targets

# Check service endpoints
kubectl get endpoints -n monitoring

# View Tekton controller logs
kubectl logs -n tekton-pipelines deployment/tekton-pipelines-controller

# Check Prometheus logs
kubectl logs -n monitoring deployment/prometheus
