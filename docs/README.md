# School ERP Documentation

Welcome to the School ERP documentation.

This documentation describes the architecture, business domains, database design, and engineering decisions behind the project.

The project follows an architecture-first approach.

Business requirements are modeled first, architecture is frozen through Architecture Decision Records (ADRs), and only then is the database implemented.

---

# Documentation Structure

## Architecture

Contains the overall system design.

Recommended reading order:

1. database-philosophy.md
2. erp-domain-model.md
3. migration-strategy.md
4. naming-conventions.md
5. dependency-graph.md

---

## Domains

Business documentation for each module.

- Identity
- Academic
- Attendance
- Finance
- Communication
- Library
- Transport
- Inventory

These documents explain the business concepts without discussing SQL.

---

## ADR

Architecture Decision Records.

Each ADR documents:

- problem
- alternatives
- decision
- consequences

No important architectural decision should exist only in code.

---

## Diagrams

Visual representation of the complete ERP.

Includes:

- Identity Domain
- Academic Domain
- Finance Domain
- Attendance Domain
- Complete ERD

---

## Database

The database follows these principles.

- Single responsibility per table
- Highly normalized
- Immutable business history
- Master vs operational separation
- Aggregate ownership
- Database enforced integrity

---

## Development Workflow

Every new feature follows this workflow.

Business Requirement

↓

Domain Analysis

↓

Architecture Discussion

↓

ADR

↓

Database Design

↓

Migration

↓

Backend

↓

Frontend