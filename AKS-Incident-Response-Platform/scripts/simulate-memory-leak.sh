#!/bin/bash
echo "🔥 SIMULATING MEMORY LEAK INCIDENT"
echo "=================================="

# First, check if pods are running
echo "1. Checking current pod status:"
kubectl get pods -n incident-demo

# Find a pod to stress
POD_NAME=$(kubectl get pods -n incident-demo -l app=memory-leak-simulator -o jsonpath='{.items[0].metadata.name}' 2>/dev/null)

if [ -z "$POD_NAME" ]; then
    echo "❌ No pods found. Deploy the application first."
    exit 1
fi

echo "2. Selected pod for stress test: $POD_NAME"

echo "3. Starting memory stress in pod..."
echo "   This will consume memory until OOM occurs"

# Execute stress command in the pod
kubectl exec -it $POD_NAME -n incident-demo -c stress-container -- stress --vm 1 --vm-bytes 90M --vm-hang 0 &

echo "4. Monitoring pod status (watch for OOMKilled):"
echo "   Press Ctrl+C to stop monitoring"

# Watch pod events
kubectl get events -n incident-demo --watch --field-selector involvedObject.name=$POD_NAME
