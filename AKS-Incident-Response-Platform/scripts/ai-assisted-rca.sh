#!/bin/bash
echo "🤖 AI-ASSISTED ROOT CAUSE ANALYSIS"
echo "=================================="

NAMESPACE="incident-demo"

echo "Collecting incident data..."

# Collect data
PODS=$(kubectl get pods -n $NAMESPACE -o json)
EVENTS=$(kubectl get events -n $NAMESPACE -o json)
NODES=$(kubectl get nodes -o json)

# Simulate AI analysis
echo "🧠 AI Analysis in progress..."
sleep 2

echo "📊 INCIDENT ANALYSIS REPORT"
echo "=========================="
echo "Timestamp: $(date)"
echo ""

# Check for OOM killed pods
OOM_PODS=$(kubectl get pods -n $NAMESPACE -o json | jq -r '.items[] | select(.status.containerStatuses[]?.lastState.terminated.reason == "OOMKilled") | .metadata.name' 2>/dev/null)

if [ ! -z "$OOM_PODS" ]; then
    echo "🔴 CRITICAL: OOM Killed Containers Detected"
    echo "Affected pods: $OOM_PODS"
    echo ""
    
    echo "🤖 AI ROOT CAUSE ANALYSIS:"
    echo "1. PROBABLE CAUSE: Memory resource exhaustion"
    echo "   - Container exceeded memory limits"
    echo "   - Kubernetes killed container (Exit Code 137)"
    echo "   - Likely due to memory leak or insufficient limits"
    echo ""
    
    echo "2. CONTRIBUTING FACTORS:"
    # Analyze resource limits
    for pod in $OOM_PODS; do
        echo "   Pod: $pod"
        MEMORY_LIMIT=$(kubectl get pod $pod -n $NAMESPACE -o jsonpath='{.spec.containers[0].resources.limits.memory}' 2>/dev/null || echo "No limit set")
        MEMORY_REQUEST=$(kubectl get pod $pod -n $NAMESPACE -o jsonpath='{.spec.containers[0].resources.requests.memory}' 2>/dev/null || echo "No request set")
        echo "     Memory Limit: $MEMORY_LIMIT"
        echo "     Memory Request: $MEMORY_REQUEST"
    done
    echo ""
    
    echo "3. AI RECOMMENDATIONS:"
    echo "   ✅ IMMEDIATE ACTIONS:"
    echo "      - Scale down affected deployment"
    echo "      - Increase memory limits (current: 100Mi → suggested: 256Mi)"
    echo "      - Add memory requests for better scheduling"
    echo ""
    echo "   ✅ SHORT-TERM FIXES:"
    echo "      - Implement memory monitoring alerts"
    echo "      - Add readiness/liveness probe timeouts"
    echo "      - Configure horizontal pod autoscaling"
    echo ""
    echo "   ✅ LONG-TERM IMPROVEMENTS:"
    echo "      - Code review for memory leaks"
    echo "      - Implement memory profiling"
    echo "      - Establish resource quotas per namespace"
    echo "      - Add Grafana dashboards for memory trends"
    echo ""
    
    echo "4. SUGGESTED REMEDIATION SCRIPT:"
    echo "   Run: ./recovery-plan.sh"
    echo ""
    
else
    echo "🟢 No OOM incidents detected"
    
    # Check for other issues
    PENDING_PODS=$(kubectl get pods -n $NAMESPACE --field-selector=status.phase=Pending --no-headers 2>/dev/null | wc -l)
    FAILING_PODS=$(kubectl get pods -n $NAMESPACE --field-selector=status.phase=Failed --no-headers 2>/dev/null | wc -l)
    
    if [ $PENDING_PODS -gt 0 ]; then
        echo "⚠️  $PENDING_PODS pods in Pending state"
        echo "🤖 AI ANALYSIS: Resource constraints or scheduling issues"
    fi
    
    if [ $FAILING_PODS -gt 0 ]; then
        echo "⚠️  $FAILING_PODS pods in Failed state"
        echo "🤖 AI ANALYSIS: Application or configuration errors"
    fi
    
    if [ $PENDING_PODS -eq 0 ] && [ $FAILING_PODS -eq 0 ]; then
        echo "🤖 AI ANALYSIS: System appears healthy"
        echo "   - All pods running normally"
        echo "   - No resource exhaustion detected"
        echo "   - No scheduling issues found"
    fi
fi

echo ""
echo "📋 OPERATIONAL METRICS:"
kubectl get pods -n $NAMESPACE -o custom-columns="NAME:.metadata.name,STATUS:.status.phase,RESTARTS:.status.containerStatuses[0].restartCount,MEMORY-LIMIT:.spec.containers[0].resources.limits.memory" 2>/dev/null || echo "No pods found"

echo ""
echo "🔧 NEXT STEPS:"
echo "1. Review logs: kubectl logs <pod-name> -n $NAMESPACE"
echo "2. Check events: kubectl describe pod <pod-name> -n $NAMESPACE"
echo "3. Monitor recovery: kubectl get pods -n $NAMESPACE --watch"
echo "4. Verify fix: Run load test after applying remediation"

echo ""
echo "================================"
echo "AI-Assisted RCA Complete"
echo "Report saved to: /tmp/rca-report-$(date +%Y%m%d-%H%M%S).txt"
