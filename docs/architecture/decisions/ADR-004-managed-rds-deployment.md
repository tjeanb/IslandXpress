# ADR-004: Amazon RDS and Single-AZ
**Status:** Accepted

**Choice:** Amazon RDS for PostgreSQL, deployed Single-AZ.

**Problem it solves:** I need a manageable database deployment without taking on unnecessary infrastructure maintenance.

**Why this choice:** 
Amazon RDS reduces the operational responsibility of provisioning and maintaining PostgreSQL infrastructure. AWS provides managed backups, patching capabilities, and recovery mechanisms, allowing me to focus on database connectivity, security, infrastructure automation, and application deployment.

**Alternative considered:** Self-managed PostgreSQL on EC2; Multi-AZ RDS.

**Why not here:** EC2 adds administration; Multi-AZ adds costs that aren't justified for my disposable development environment.

**Trade-off accepted:** Ongoing RDS costs, less host-level control, and no automatic cross-AZ failover.

**What would make me choose differently:** 
For a production environment where database downtime significantly affects deliveries, I would evaluate Multi-AZ RDS against the business's availability targets and downtime costs. If the project required minimizing infrastructure expenses above all else, I would reconsider self-managed PostgreSQL for development.