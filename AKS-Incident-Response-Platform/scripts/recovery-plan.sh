#!/bin/bash
echo "🚑 INCIDENT RECOVERY PLAN"
echo "========================"

NAMESPACE="incident-demo"

echo "1. Immediate Actions:"
echo "   a) Scale down problematic deployment"
kubectl scale deployment memory-leak-simulator -n $NAMESPACE --replicas=0

echo "   b) Wait for pods to terminate"
sleep 10

echo "   c) Check pod status"
kubectl get pods -n $NAMESPACE

echo -e "\n2. Fix Resource Limits:"
echo "   Updating memory limits to prevent future OOM..."

# Create a patched deployment with higher limits
cat > /tmp/patch-deployment.yaml << 'PATCH_EOF'
spec:
  template:
    spec:
      containers:
      - name: stress-container
        resources:
          limits:
            memory: "200Mi"  # Increased from 100Mi
            cpu: "300m"
          requests:
            memory: "100Mi"
            cpu: "50m"
PATCH_EOF

kubectl patch deployment memory-leak-simulator -n $NAMESPACE --patch-file /tmp/patch-deployment.yaml

echo "3. Gradual Recovery:"
echo "   a) Scale up to 1 replica first"
kubectl scale deployment memory-leak-simulator -n $NAMESPACE --replicas=1

echo "   b) Wait and monitor"
sleep 30
kubectl get pods -n $NAMESPACE

echo "   c) If stable, scale to full capacity"
kubectl scale deployment memory-leak-simulator -n $NAMESPACE --replicas=2

echo -e "\n4. Post-Recovery Verification:"
kubectl get pods -n $NAMESPACE
kubectl top pods -n $NAMESPACE 2>/dev/null || echo "   Metrics server not ready"

echo -e "\n✅ Recovery complete!"
echo "Monitor the application for stability"
