#!/bin/bash
echo "💰 AZURE COST MONITORING"
echo "========================"

RESOURCE_GROUP="rg-aks-incident-response"

echo "Current resource usage:"
echo ""

echo "1. Resource Group Overview:"
az group show --name $RESOURCE_GROUP --query "{name: name, location: location, state: properties.provisioningState}"

echo ""
echo "2. Current Resources and their status:"
az resource list --resource-group $RESOURCE_GROUP --output table

echo ""
echo "3. AKS Cluster Details:"
az aks show --resource-group $RESOURCE_GROUP --name aks-incident-demo --query "{name: name, status: provisioningState, nodeCount: agentPoolProfiles[0].count, vmSize: agentPoolProfiles[0].vmSize, location: location}" --output table 2>/dev/null || echo "AKS not ready yet"

echo ""
echo "4. Estimated Daily Cost (rough calculation):"
echo "   - AKS Cluster Management: FREE"
echo "   - 2x Standard_B2s VMs: ~$30-40/month (~$1-2/day)"
echo "   - Load Balancer: ~$18/month (~$0.60/day)"
echo "   - ACR Basic: ~$5/month (~$0.17/day)"
echo "   - Storage: ~$1-2/month"
echo ""
echo "   ESTIMATED TOTAL: $2-3/day"
echo "   Your $200 credit should last: 60-90 days if only this project runs"

echo ""
echo "💡 COST OPTIMIZATION TIPS:"
echo "   - Stop AKS when not using: az aks stop --resource-group $RESOURCE_GROUP --name aks-incident-demo"
echo "   - Start when needed: az aks start --resource-group $RESOURCE_GROUP --name aks-incident-demo"
echo "   - Delete resources when done: az group delete --name $RESOURCE_GROUP"

echo ""
echo "To check actual costs:"
echo "Visit: https://portal.azure.com -> Cost Management + Billing"
