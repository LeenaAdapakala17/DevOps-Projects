#!/bin/bash
echo "🔍 COMPREHENSIVE CLEANUP VERIFICATION"
echo "====================================="

echo "1. Resource Group Status:"
az group show --name rg-aks-incident-response 2>/dev/null && echo "⚠️ Still exists" || echo "✅ Deleted"

echo "2. Any remaining AKS clusters:"
CLUSTERS=$(az aks list --query "length([*])" -o tsv)
echo "   Total AKS clusters: $CLUSTERS"

echo "3. Any remaining ACRs:"
ACRS=$(az acr list --query "length([*])" -o tsv)  
echo "   Total ACRs: $ACRS"

echo "4. Running VMs:"
VMS=$(az vm list --query "length([*])" -o tsv)
echo "   Total VMs: $VMS"

echo "5. Load Balancers:"
LBS=$(az network lb list --query "length([*])" -o tsv)
echo "   Total Load Balancers: $LBS"

if [ "$CLUSTERS" -eq 0 ] && [ "$ACRS" -eq 0 ] && [ "$VMS" -eq 0 ]; then
    echo ""
    echo "✅ CLEANUP SUCCESSFUL!"
    echo "💰 No expensive resources found running"
else
    echo ""
    echo "⚠️ Some resources may still be running"
    echo "Check the Azure Portal for details"
fi
