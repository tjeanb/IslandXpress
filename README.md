#  IslandXpress

## Project Overview

IslandXpress is a cloud-based package delivery management platform designed around a hypothetical last-mile logistics business in Jamaica.

The platform is intended to support three primary users:

- **Customers:** Create delivery requests and track delivery status.
- **Dispatchers:** Manage incoming requests and assign drivers.
- **Drivers:** View assigned deliveries and update delivery progress.

The goal of this project is to design, deploy, secure, and operate the supporting infrastructure using AWS, Terraform, Kubernetes, and DevOps practices.

## Engineering Objectives

IslandXpress is an independent Cloud/DevOps portfolio project focused on developing practical engineering skills, including:

- Infrastructure as Code using Terraform.
- AWS networking, security, and infrastructure management.
- Container orchestration using Amazon EKS.
- CI/CD and deployment automation.
- Observability, troubleshooting, and operational recovery.
- Architecture decision-making based on business requirements, cost, reliability, and security.

The emphasis is not simply on deploying AWS services, but on understanding **why architectural choices are made, which trade-offs they introduce, and how to validate them**.

## Infrastructure Architecture

The development environment uses an ephemeral infrastructure approach to minimize personal AWS expenses.

### Implemented

- Terraform S3 remote state backend.
- Custom VPC spanning two Availability Zones.
- Public, private application, and private database subnets.
- Internet Gateway, NAT Gateway, and route tables.
- Amazon RDS PostgreSQL (Single-AZ).
- RDS database subnet group and Security Group.
- RDS-managed master credentials through AWS Secrets Manager.

### Planned

- Amazon EKS with managed worker nodes.
- Kubernetes-based application deployment.
- Secure application-to-database connectivity.
- IAM-based workload access to AWS services.
- Application Load Balancer and ingress configuration.
- CI/CD pipelines.
- Monitoring, logging, and operational testing.

## Architecture Decisions

Significant technical decisions are documented through Architecture Decision Records (ADRs).

| Decision | Documentation |
|---|---|
| Ephemeral AWS development infrastructure | [ADR-001](docs/architecture/decisions/ADR-001-ephemeral-infrastructure.md) |
| Amazon EKS for development | [ADR-002](docs/architecture/decisions/ADR-002-eks-for-development.md) |
| PostgreSQL database selection | [ADR-003](docs/architecture/decisions/ADR-003-postgresql-database.md) |
| Amazon RDS and Single-AZ deployment | [ADR-004](docs/architecture/decisions/ADR-004-managed-rds-deployment.md) |

Each ADR documents the problem, rationale, alternatives, accepted trade-offs, and conditions that would justify changing the decision.

## Infrastructure Validation

The following infrastructure checks have been completed:

- Terraform successfully provisioned the VPC and RDS resources.
- AWS Console verification confirmed the deployed networking resources.
- RDS PostgreSQL reached the `Available` state.
- A subsequent `terraform plan` reported no changes.

Application connectivity, database restore testing, and end-to-end delivery workflows have not yet been validated.

## Development Environment

The AWS development infrastructure is intentionally temporary. Resources are provisioned during development sessions and destroyed afterward to control costs.

This environment is not intended to represent a production-ready, highly available deployment.

## Project Status

**Current phase:** Foundation infrastructure completed; EKS platform implementation is next.

This README will evolve as additional infrastructure, deployments, security controls, and operational validations are completed.