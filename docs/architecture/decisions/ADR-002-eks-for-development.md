# ADR-002: Architectural Decision

**Status:** Accepted

**Choice:** Amazon EKS for the development environment.

**Problem it solves:** Provides a managed Kubernetes environment for practicing cloud-native infrastructure and operations.

**Why this choice:** Develop practical AWS and Kubernetes engineering skills through hands-on deployment, automation, security, and troubleshooting.

**Alternative considered:** EC2 with Docker and ECS with Fargate.

**Why not here:** EC2 with Docker and ECS with Fargate could host IslandXpress with less Kubernetes-specific complexity. However, neither would provide the same hands-on experience with Kubernetes workloads, Services, networking, deployments, and cluster operations.

**Trade-off accepted:** EKS introduces managed control-plane costs, Kubernetes operational complexity, and additional provisioning and troubleshooting responsibilities. These costs are accepted for learning purposes and controlled through ephemeral infrastructure.

**What would make me choose differently:** A real production deployment with a smaller operational team, tight budget, and no Kubernetes-specific requirements.