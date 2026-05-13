#!/bin/bash
echo "🔍 INCIDENT INVESTIGATION TOOLKIT"
echo "================================"

NAMESPACE="incident-demo"

echo "1. Pod Status Overview:"
kubectl get pods -n $NAMESPACE -o wide

echo -e "\n2. Recent Events (last 10):"
kubectl get events -n $NAMESPACE --sort-by='.metadata.creationTimestamp' | tail -10

echo -e "\n3. Resource Usage:"
kubectl top pods -n $NAMESPACE 2>/dev/null || echo "   Metrics server not available yet"

echo -e "\n4. Pod Descriptions (looking for OOMKilled):"
for pod in $(kubectl get pods -n $NAMESPACE -o jsonpath='{.items[*].metadata.name}'); do
    echo "   Checking pod: $pod"
    kubectl describe pod $pod -n $NAMESPACE | grep -A5 -B5 "OOMKilled\|ExitCode\|Reason"
done

echo -e "\n5. Container Logs (last 20 lines each):"
for pod in $(kubectl get pods -n $NAMESPACE -o jsonpath='{.items[*].metadata.name}'); do
    echo "   Logs from pod: $pod"
    kubectl logs $pod -n $NAMESPACE --tail=20 2>/dev/null || echo "   No logs available"
done

echo -e "\n6. Node Resource Status:"
kubectl describe nodes | grep -A5 "Allocated resources"

echo -e "\n================================"
echo "Investigation complete. Look for:"
echo "- Exit Code 137 (OOMKilled)"
echo "- Memory usage spikes"
echo "- Pod restart counts"
echo "- Node memory pressure"
