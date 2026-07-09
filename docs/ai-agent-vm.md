# GCP AI Agent VM

## Host
- Name: ai-agent-01
- Zone: us-central1-a
- Machine: e2-standard-2
- OS: Ubuntu 24.04
- Runtime: Docker

## Running Services
- LiteLLM container on port 4000

## Validation
- docker run hello-world succeeded
- litellm container running
- localhost:4000 responding

## Notes
This VM is an early AI agent runtime host for testing model gateways before moving workloads to GKE.
