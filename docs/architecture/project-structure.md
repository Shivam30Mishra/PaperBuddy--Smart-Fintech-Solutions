# Project Structure

## Purpose

This document describes the organization of the School ERP repository.

A consistent project structure improves discoverability, onboarding, and long-term maintainability.

Every file should have a clear purpose and a predictable location.

---

# Repository Layout

```
school-erp/
│
├── docs/
│
├── supabase/
│
├── src/
│
├── tests/
│
├── scripts/
│
├── .github/
│
├── package.json
└── README.md
```

---

# Documentation

```
docs/
│
├── README.md
│
├── architecture/
│
├── domains/
│
├── adr/
│
└── diagrams/
```

Documentation is treated as a first-class part of the project.

Architecture changes must update the documentation before implementation.

---

# Supabase

```
supabase/
│
├── migrations/
│
├── functions/
│
├── seeds/
│
├── config.toml
│
└── tests/
```

Responsibilities

migrations/

Database schema evolution.

functions/

Edge Functions.

One folder per function.

Example

```
functions/

attendance/

notifications/

payments/

analytics/
```

seeds/

Development seed data.

tests/

Database integration tests.

---

# Source Code

```
src/
│
├── api/
├── services/
├── repositories/
├── shared/
├── config/
└── utils/
```

Business logic should remain outside SQL whenever practical.

Database functions should focus on reusable data operations rather than application orchestration.

---

# Tests

```
tests/
│
├── unit/
├── integration/
├── e2e/
└── fixtures/
```

Every feature should include appropriate tests.

---

# Scripts

```
scripts/
│
├── seed/
├── migration/
├── maintenance/
└── utilities/
```

Scripts automate repetitive engineering tasks.

---

# GitHub

```
.github/

workflows/

ISSUE_TEMPLATE/

PULL_REQUEST_TEMPLATE/
```

Repository automation belongs here.

---

# Documentation Organization

```
docs/

README.md

↓

architecture/

↓

domains/

↓

adr/

↓

diagrams/
```

Recommended reading order

README

↓

Database Philosophy

↓

ERP Domain Model

↓

Migration Strategy

↓

Naming Conventions

↓

Domain Documents

↓

ADRs

---

# Domain Documentation

```
domains/

identity.md

academic.md

attendance.md

assessment.md

finance.md

communication.md

library.md

transport.md

inventory.md

hostel.md
```

Each document owns one bounded context.

---

# ADR

```
adr/

ADR-001

ADR-002

ADR-003
```

Every significant architectural decision should have a corresponding ADR.

Code should never become the only record of a design decision.

---

# Diagrams

```
diagrams/

identity.drawio

academic.drawio

attendance.drawio

finance.drawio

complete-erd.drawio
```

Diagrams complement—not replace—the written documentation.

---

# Database Development Workflow

```
Business Requirement

↓

Domain Analysis

↓

Architecture

↓

ADR

↓

Migration

↓

Edge Function

↓

Backend

↓

Frontend

↓

Testing

↓

Deployment
```

---

# Folder Ownership

| Folder | Responsibility |
|----------|---------------|
| docs | Architecture and business documentation |
| supabase/migrations | Database schema |
| supabase/functions | Edge Functions |
| supabase/seeds | Development data |
| src | Application code |
| tests | Automated testing |
| scripts | Utility automation |
| .github | Repository automation |

Each folder should have a single, clearly defined responsibility.

---

# Repository Principles

- Documentation is part of the product.
- Architecture drives implementation.
- SQL implements business rules.
- Business logic should remain modular.
- New modules should fit into the existing structure rather than creating ad hoc folders.
- The repository should remain understandable to a new contributor without external guidance.

---

# Summary

The repository structure reflects the architecture of the ERP.

Every folder has a defined responsibility, every module has a predictable location, and every contributor should be able to navigate the project with confidence.