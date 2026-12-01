# ADR-003: PostegreSQL decision
**Status:** Accepted

**Choice:** PostgreSQL as the relational database.

**Problem it solves:** IslandXpress must prevent multiple dispatchers from assigning different drivers to the same delivery. It must also ensure that an assignment and its corresponding history record are saved together or neither is saved, preventing inconsistent operational records.

**Why this choice:** 
- Relational data: Deliveries, drivers, customers, and assignments have relationships that must be maintained consistently.

- ACID transactions: A driver assignment and its corresponding audit-history record can commit or roll back together, preventing incomplete updates.

- Concurrency control: PostgreSQL supports conditional updates and transactions that help prevent competing dispatchers from accidentally overwriting confirmed driver assignments.

- SQL: Supports querying related delivery, driver, and customer information for dispatching, tracking, and reporting.

**Alternative considered:** MySQL and DynamoDB

**Why not here:** MySQL is viable; DynamoDB would require a different access-pattern-focused data model

**Trade-off accepted:** Relational schema management and database scaling considerations

**What would make me choose differently:** Significantly different data relationships, access patterns, or operational requirements