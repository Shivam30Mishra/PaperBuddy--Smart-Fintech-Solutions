# ERP Domain Model

## Purpose

This document describes the business domain model of the School ERP.

It defines the major business domains, their responsibilities, ownership boundaries, and relationships.

This document intentionally avoids database implementation details.

Its purpose is to describe **how the school operates**, not how the application is implemented.

---

# Design Philosophy

The ERP follows Domain-Driven Design (DDD).

The system is divided into independent business domains called **Bounded Contexts**.

Each context owns its own business concepts, rules, and lifecycle.

A business concept should belong to exactly one bounded context.

---

# High-Level Architecture

```
School ERP
│
├── Identity
├── Academic
├── Attendance
├── Assessment
├── Finance
├── Communication
├── Library
├── Transport
├── Inventory
├── Hostel
└── Analytics
```

Each domain is responsible for solving one business problem.

---

# Identity Domain

## Purpose

Defines every person that exists inside the ERP.

This domain answers:

> Who are the people interacting with the school?

---

## Entities

```
Users
│
├── Students
├── Teachers
└── Parents
```

---

## Responsibilities

Owns:

- authentication identity
- profile information
- permanent personal information

Does not own:

- attendance
- marks
- fees
- enrollments
- report cards

Those belong to operational domains.

---

# Academic Domain

## Purpose

Defines the academic structure of the school.

This is the heart of the ERP.

---

## Master Data

```
Classes

Subjects

Academic Years
```

These represent permanent academic definitions.

---

## Operational Data

```
Academic Year
        │
        ▼
Class Offerings
        │
        ├──────────────┐
        ▼              ▼
Sections     Subject Offerings
        │              │
        │              ▼
        │      Teacher Assignments
        │
        ▼
Enrollments
```

---

## Responsibilities

Owns:

- academic structure
- curriculum
- classroom organization
- promotions
- teacher allocation

Does not own:

- attendance
- marks
- fee payments

Those belong to other domains.

---

# Attendance Domain

## Purpose

Records daily student participation.

---

## Aggregate

```
Enrollment

↓

Attendance
```

Attendance belongs to an enrollment.

Never directly to a student.

---

# Assessment Domain

## Purpose

Measures academic performance.

---

## Aggregate

```
Subject Offering
        │
        ▼
Exams
        │
        ▼
Marks
        │
        ▼
Report Cards
```

---

## Responsibilities

Owns:

- exams
- marks
- grading
- report cards

---

# Finance Domain

## Purpose

Manages financial operations.

---

## Aggregate

```
Enrollment
      │
      ▼
Fee Structure
      │
      ▼
Fee Records
      │
      ▼
Payments
```

---

## Responsibilities

Owns:

- fee plans
- invoices
- payments
- scholarships

---

# Communication Domain

## Purpose

Delivers information.

---

Examples

- WhatsApp
- SMS
- Email
- Push Notifications

---

Responsibilities

Owns:

- notification templates
- notification delivery
- communication history

Does not own attendance or academic records.

---

# Library Domain

## Purpose

Manages library resources.

---

Aggregate

```
Enrollment

↓

Book Issues
```

---

# Transport Domain

## Purpose

Manages transportation.

---

Aggregate

```
Enrollment

↓

Vehicle Allocation
```

---

# Inventory Domain

## Purpose

Tracks school assets.

Examples:

- laboratory equipment
- computers
- furniture
- stationery

---

# Hostel Domain

## Purpose

Manages residential facilities.

Examples:

- room allocation
- hostel attendance
- mess billing

---

# Analytics Domain

## Purpose

Provides reporting and AI insights.

Unlike other domains, Analytics does not own business data.

It reads data from every operational domain.

Examples:

- attendance trends
- academic performance
- fee collection
- student risk prediction
- teacher workload
- AI recommendations

---

# Aggregate Hierarchy

```
School
│
├── Identity
│
├── Academic
│      │
│      ▼
│ Academic Year
│      │
│      ▼
│ Class Offering
│      ├──────────────┐
│      ▼              ▼
│ Sections     Subject Offerings
│      │              │
│      │              ▼
│      │      Teacher Assignments
│      │
│      ▼
│ Enrollments
│
├── Attendance
│      ▼
│ Attendance Records
│
├── Assessment
│      ▼
│ Exams
│      ▼
│ Marks
│
├── Finance
│      ▼
│ Fee Records
│      ▼
│ Payments
│
└── Communication
       ▼
Notification Deliveries
```

---

# Cross-Domain Relationships

The ERP minimizes direct dependencies between domains.

Instead, operational identity is shared through stable aggregates.

Examples:

Attendance

↓

Enrollment

Assessment

↓

Enrollment

Finance

↓

Enrollment

Communication

↓

Enrollment

This keeps each domain independent while preserving business consistency.

---

# Domain Ownership Rules

Every business entity belongs to exactly one domain.

Examples:

Students

Identity

Attendance

Attendance

Fee Records

Finance

Marks

Assessment

Teacher Assignments

Academic

This avoids duplicated ownership and conflicting business rules.

---

# Extensibility

The domain model is designed to support future modules without changing the core architecture.

Future examples include:

- AI Copilot
- Online Learning
- Visitor Management
- Alumni Management
- Campus Security
- Event Management
- Health Records
- Learning Management System (LMS)

These modules should integrate with existing aggregates rather than introducing duplicate concepts.

---

# Guiding Principle

The ERP is a model of how a school operates.

Technology choices, frameworks, databases, and programming languages may change over time.

The business domain should remain stable.

Every new feature should integrate into the existing domain model rather than reshaping it.