# Architecture Decision Records

## ADR-001: EventBridge for Service Decoupling

**Status**: Accepted

**Context**: Microservices need to communicate without tight coupling.

**Decision**: Use Amazon EventBridge custom event bus as the messaging backbone.

**Consequences**: Services publish events without knowing subscribers; new services can subscribe without modifying publishers.

---

## ADR-002: Step Functions for Workflow Orchestration

**Status**: Accepted

**Context**: Order processing involves multiple sequential and parallel steps.

**Decision**: Use AWS Step Functions Standard Workflows for order processing.

**Consequences**: Full visibility into workflow state, built-in retry logic, and easy debugging via execution history.

---

## ADR-003: DynamoDB for Order Storage

**Status**: Accepted

**Context**: Orders need fast read/write access with flexible schema.

**Decision**: Use DynamoDB with `orderId` as partition key and TTL for data lifecycle.

**Consequences**: Single-digit millisecond latency, auto-scaling, and no schema migrations.

---

## ADR-004: Lambda for Microservices

**Status**: Accepted

**Context**: Each business domain needs independent deployable compute.

**Decision**: Each service (Order, Inventory, Payment, Notification) is a separate Lambda function.

**Consequences**: Independent scaling, isolated failure domains, and per-service IAM policies.
