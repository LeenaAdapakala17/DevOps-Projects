#!/bin/bash
echo "🔄 AUTO-MONITORING AKS CREATION AND DEPLOYMENT"
echo "============================================="

RESOURCE_GROUP="rg-aks-incident-response"
AKS_NAME="aks-incident-demo"
CHECK_INTERVAL=30

echo "Starting monitoring at $(date)"
echo "Will check every $CHECK_INTERVAL seconds..."
echo "Press Ctrl+C to stop monitoring"
echo ""

while true; do
    STATUS=$(az aks show --resource-group $RESOURCE_GROUP --name $AKS_NAME --query "provisioningState" -o tsv 2>/dev/null || echo "Creating")
    
    echo "$(date): AKS Status = $STATUS"
    
    if [ "$STATUS" = "Succeeded" ]; then
        echo ""
        echo "🎉 AKS CLUSTER IS READY!"
        echo "========================"
        
        # Get credentials
        echo "Getting AKS credentials..."
        az aks get-credentials --resource-group $RESOURCE_GROUP --name $AKS_NAME --overwrite-existing
        
        # Test connection
        echo "Testing cluster connection..."
        kubectl get nodes
        
        # Deploy application
        echo ""
        echo "🚀 Auto-deploying application..."
        kubectl apply -f k8s/namespace.yaml
        kubectl apply -f k8s/stress-test-deployment.yaml
        kubectl apply -f k8s/service.yaml
        kubectl apply -f k8s/monitoring-setup.yaml
        
        echo "Waiting for pods to be ready..."
        sleep 30
        
        # Show status
        echo ""
        echo "✅ DEPLOYMENT COMPLETE!"
        echo "======================="
        kubectl get all -n incident-demo
        
        echo ""
        echo "🎯 READY FOR INCIDENT RESPONSE DEMO!"
        echo "==================================="
        echo "Run these commands to start the demo:"
        echo "1. ./demo-workflow.sh (full automated demo)"
        echo "2. ./simulate-memory-leak.sh (manual incident simulation)"
        echo "3. ./verify-deployment.sh (check deployment status)"
        
        break
        
    elif [ "$STATUS" = "Failed" ]; then
        echo "❌ AKS creation failed!"
        break
        
    else
        echo "   Still creating... next check in $CHECK_INTERVAL seconds"
    fi
    
    sleep $CHECK_INTERVAL
done
