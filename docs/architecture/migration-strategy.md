# Migration Strategy

## Purpose

This document defines the standards for designing, organizing, reviewing, and executing database migrations for the School ERP.

A migration is a permanent record of a change to the database schema.

Migrations are treated as source code and form part of the system's architectural history.

---

# Objectives

The migration strategy is designed to ensure that:

- Database evolution is predictable.
- Schema history is reproducible.
- New developers can understand migration order.
- Production deployments remain safe.
- Every migration has a clear business purpose.

---

# Guiding Principles

## 1. Architecture Before SQL

No migration should be written until:

- the business requirement is understood,
- the domain model is defined,
- the architecture is reviewed,
- and the design decision is accepted.

SQL is the implementation of architecture—not the design process itself.

---

## 2. One Migration, One Responsibility

Each migration must perform a single logical change.

Examples:

- Create `students`
- Create `academic_years`
- Create `sections`
- Add teacher assignment role enum

Avoid combining unrelated changes into a single migration.

---

## 3. Forward-Only History

Applied migrations are immutable.

Once a migration has been executed in a shared environment:

- it must never be edited,
- renamed,
- reordered,
- or deleted.

Corrections must be introduced through new migrations.

---

## 4. Dependency-Driven Ordering

Migrations are ordered according to business dependencies.

A child entity must never be created before its parent.

Example:

```
schools
    ↓
users
    ↓
students
    ↓
enrollments
    ↓
attendance
```

This ordering ensures that foreign key relationships can always be created safely.

---

## 5. Prefer Database Integrity

Business rules should be enforced by the database whenever practical.

Use:

- Primary Keys
- Foreign Keys
- UNIQUE constraints
- CHECK constraints
- Partial UNIQUE indexes

Application code should complement—not replace—database integrity.

---

## 6. Avoid Premature Optimization

Design for correctness first.

Performance optimizations such as denormalization, materialized views, or caching should only be introduced after measuring real bottlenecks.

---

# Migration Categories

The project organizes migrations into logical phases.

## Phase 1 — Core Infrastructure

- Extensions
- Enums
- Utility Functions

---

## Phase 2 — Identity

- Schools
- Users
- Students
- Teachers
- Parents
- Parent-Student Relationships

---

## Phase 3 — Academic Master Data

- Classes
- Subjects
- Academic Years

---

## Phase 4 — Academic Operations

- Class Offerings
- Sections
- Subject Offerings
- Teacher Assignments
- Enrollments
- Promotions

---

## Phase 5 — Academic Activities

- Attendance
- Homework
- Assessments
- Marks
- Report Cards

---

## Phase 6 — Administrative Modules

- Finance
- Library
- Transport
- Hostel
- Inventory

---

## Phase 7 — Communication & Analytics

- Notifications
- Audit Logs
- Dashboards
- AI Support
- Reporting

---

# Migration Naming

Migration files follow chronological numbering.

Example:

```
001_create_core_enums.sql
002_create_common_functions.sql
003_create_schools.sql
...
015_create_teacher_assignments.sql
```

The filename should describe the primary responsibility of the migration.

---

# SQL Standards

Every migration should:

- begin with a descriptive header,
- create objects in dependency order,
- include constraints immediately after table creation,
- create indexes after constraints,
- include comments where business intent is not obvious.

---

# Constraint Strategy

Constraints should be added during table creation whenever possible.

Preferred order:

1. Primary Key
2. Foreign Keys
3. CHECK Constraints
4. UNIQUE Constraints
5. Indexes

This keeps the schema self-documenting.

---

# Enum Strategy

Enums represent stable business vocabularies.

Examples:

- user_role
- academic_year_status
- teacher_assignment_role

Enums should not be created for values expected to change frequently.

---

# Trigger Strategy

Triggers should be used sparingly.

Appropriate uses include:

- updating timestamps,
- audit logging,
- maintaining derived metadata.

Business workflows should remain in the application or service layer unless they must be enforced universally.

---

# Function Strategy

Reusable SQL logic should be encapsulated in database functions only when it provides a clear benefit.

Examples:

- reusable validations,
- reporting helpers,
- immutable utility functions.

Complex business orchestration should remain outside the database.

---

# Index Strategy

Indexes should be created to support:

- primary lookups,
- foreign key joins,
- uniqueness,
- common filtering patterns.

Avoid creating indexes "just in case."

Each index should have a measurable purpose.

---

# Rollback Philosophy

Development environments may reset migrations during early design.

Production environments should rely on forward-only migrations.

Schema evolution is preferred over destructive rollback.

---

# Review Checklist

Every migration should answer the following questions before approval:

- Does it solve one business problem?
- Does it respect the domain model?
- Are constraints complete?
- Are indexes justified?
- Does it introduce unnecessary duplication?
- Is naming consistent?
- Can another developer understand its purpose without external explanation?

---

# Long-Term Maintenance

As the ERP evolves:

- new modules should extend the existing architecture,
- historical migrations remain unchanged,
- documentation must be updated before implementation,
- ADRs must capture significant architectural decisions.

---

# Summary

A migration is more than SQL.

It is a permanent architectural milestone.

Every migration should reflect a deliberate business decision, preserve historical consistency, and contribute to a database that remains understandable for years to come.