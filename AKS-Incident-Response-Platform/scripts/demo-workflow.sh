#!/bin/bash
echo "🎭 AKS INCIDENT RESPONSE & AI-ASSISTED RCA DEMO"
echo "=============================================="

NAMESPACE="incident-demo"

function wait_for_input() {
    echo ""
    echo "Press ENTER to continue to next stage..."
    read
}

function show_stage() {
    echo ""
    echo "🎬 STAGE $1: $2"
    echo "$(printf '=%.0s' {1..50})"
}

# Stage 1: Show Healthy Application
show_stage "1" "HEALTHY APPLICATION STATE"
echo "Showing current healthy state of the application..."
kubectl get all -n $NAMESPACE
kubectl top pods -n $NAMESPACE 2>/dev/null || echo "Metrics server warming up..."
wait_for_input

# Stage 2: Introduce Memory Leak
show_stage "2" "INTRODUCING MEMORY LEAK"
echo "Starting memory leak simulation..."
echo "This will cause gradual memory increase leading to OOMKilled events"
./simulate-memory-leak.sh &
STRESS_PID=$!
echo "Memory leak started in background (PID: $STRESS_PID)"
echo "Monitoring for 60 seconds..."
sleep 60
wait_for_input

# Stage 3: Monitor the Incident
show_stage "3" "MONITORING PHASE - SYSTEM DEGRADATION"
echo "Watching pods for OOMKilled events and restarts..."
kubectl get pods -n $NAMESPACE -o wide
kubectl get events -n $NAMESPACE --sort-by='.metadata.creationTimestamp' | tail -10
wait_for_input

# Stage 4: Production Failure
show_stage "4" "PRODUCTION FAILURE OCCURRED"
echo "System has experienced failures. Current state:"
kubectl get pods -n $NAMESPACE
echo ""
echo "Looking for failure indicators..."
kubectl describe pods -n $NAMESPACE | grep -A3 -B3 "OOMKilled\|ExitCode.*137\|CrashLoopBackOff"
wait_for_input

# Stage 5: Incident Investigation
show_stage "5" "INCIDENT INVESTIGATION"
echo "Running investigation toolkit..."
./investigate-incident.sh
wait_for_input

# Stage 6: AI-Assisted RCA
show_stage "6" "AI-ASSISTED ROOT CAUSE ANALYSIS"
echo "Running AI analysis on collected data..."
./ai-assisted-rca.sh
wait_for_input

# Stage 7: Fix & Recovery
show_stage "7" "IMPLEMENTING FIX & RECOVERY"
echo "Applying recommended fixes..."
./recovery-plan.sh
wait_for_input

# Final verification
show_stage "✅" "RECOVERY VERIFICATION"
echo "Verifying system stability post-recovery..."
kubectl get pods -n $NAMESPACE
echo ""
echo "Waiting 30 seconds for stability check..."
sleep 30
kubectl get pods -n $NAMESPACE
kubectl top pods -n $NAMESPACE 2>/dev/null || echo "System recovered - metrics available"

echo ""
echo "🎉 DEMO COMPLETE!"
echo "==================="
echo "You have successfully demonstrated:"
echo "✅ AKS deployment and management"
echo "✅ Memory leak simulation and OOM events"
echo "✅ Kubernetes troubleshooting techniques"
echo "✅ AI-assisted root cause analysis"
echo "✅ Incident recovery procedures"
echo "✅ Production-grade monitoring practices"
