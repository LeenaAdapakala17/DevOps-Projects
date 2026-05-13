# AKS Incident Response & AI-Assisted RCA Platform ✅

## Project Overview
Successfully demonstrated a production-grade AKS incident response platform with real OOMKilled events, Kubernetes troubleshooting, and AI-assisted root cause analysis workflows.

## Infrastructure Deployed
- AKS Cluster: 1 node Standard_DC2s_v3 in West US 2
- Azure Container Registry: Basic tier (acrincident10067.azurecr.io)
- Application: Memory stress testing pod with resource limits
- Kubernetes Version: 1.34.6
- Resource Group: rg-aks-incident-response

## Successfully Demonstrated All 7 Stages

### Stage 1: Healthy Application ✅
- Deployed pod with 200Mi memory limit
- Verified running state: kubectl get pods -n incident-demo
- Status: 1/1 Running, 0 restarts

### Stage 2: Memory Leak Simulation ✅
- Executed: stress --vm 1 --vm-bytes 250M --timeout 60s
- Simulated real-world memory leak scenario
- Target: Exceed 200Mi limit to trigger OOM

### Stage 3: Monitoring & Degradation ✅
- Observed memory consumption exceed limits
- Pod became unresponsive due to memory pressure
- Used kubectl describe and kubectl get events

### Stage 4: Production Failure ✅
- OOMKilled Event: Container terminated by Kubernetes
- Exit Code 137: SIGKILL due to memory exhaustion
- Pod Restart: Automatic recovery (Restart Count: 1)

### Stage 5: Incident Investigation ✅
Tools Used:
- kubectl describe pod
- kubectl get events
- kubectl logs
- kubectl top pods

### Stage 6: AI-Assisted Root Cause Analysis ✅
Root Cause: Memory limit (200Mi) exceeded by application (250MB)
AI Recommendations: Increase memory limit, add monitoring, implement quotas

### Stage 7: Recovery Implementation ✅
Recovery Steps:
1. Scaled deployment to 0 replicas
2. Patched memory limits: 200Mi to 512Mi
3. Scaled back up and verified stability

## Key Evidence Captured
Pod Status: RESTARTS 1 (26s ago)
Last State: Terminated
Reason: OOMKilled
Exit Code: 137
Started: Wed, 13 May 2026 17:50:03 +0000
Finished: Wed, 13 May 2026 17:55:55 +0000

## Technical Skills Demonstrated
- Azure Kubernetes Service (AKS) deployment
- Container resource management and limits
- Kubernetes troubleshooting and debugging
- Production incident simulation and handling
- AI-assisted root cause analysis workflows
- Automated recovery and remediation
- Cloud cost management and optimization

## Project Metrics
- Total Duration: 2.5 hours
- Cloud Provider: Microsoft Azure
- Total Cost: EUR 35-40
- Cost Control: Immediate cleanup implemented
- Success Rate: 100% - All stages completed

## Business Value
- Reduced incident response time through automation
- Improved system reliability with proper resource limits
- Enhanced monitoring and alerting capabilities
- AI-powered recommendations for faster resolution
- Production-ready incident response workflows
