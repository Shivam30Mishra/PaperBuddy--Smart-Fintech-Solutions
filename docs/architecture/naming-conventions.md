# Naming Conventions

## Purpose

This document defines the naming standards for all database objects in the School ERP.

Consistent naming improves readability, reduces ambiguity, and makes the database easier to maintain as it grows.

These conventions apply to:

- Tables
- Columns
- Constraints
- Indexes
- Enums
- Functions
- Triggers
- Views
- Materialized Views
- Migrations
- Schemas

All new database objects must follow these standards.

---

# General Principles

## Use lowercase

Always use lowercase names.

✅ Good

students

teacher_assignments

academic_years

❌ Bad

Students

Student

ACADEMIC_YEARS

---

## Use snake_case

Separate words using underscores.

✅ Good

teacher_assignments

created_at

student_id

❌ Bad

teacherAssignments

TeacherAssignments

teacher-assignments

---

## Use plural table names

Tables represent collections.

Examples:

students

teachers

parents

subjects

sections

enrollments

Avoid singular names.

---

## Use singular enum values

Enum values describe one state.

Example:

ACTIVE

COMPLETED

CLASS_TEACHER

Never use plural enum values.

---

# Table Naming

Table names should represent business concepts.

Examples:

schools

users

students

teachers

parents

classes

subjects

academic_years

class_offerings

sections

subject_offerings

teacher_assignments

enrollments

promotions

attendance_records

fee_records

payments

---

# Column Naming

## Primary Keys

Every table uses

id

Example

```
students

id
```

Never use

student_id

as the primary key.

---

## Foreign Keys

Foreign keys follow

```
<referenced_table_singular>_id
```

Examples

student_id

teacher_id

school_id

section_id

class_offering_id

academic_year_id

subject_offering_id

---

## Timestamp Columns

Standard timestamp columns

created_at

updated_at

Use timezone-aware timestamps.

---

## Boolean Columns

Boolean names should answer a yes/no question.

Examples

is_active

is_deleted

is_default

has_transport

Avoid names like

active

deleted

default

---

## Date Columns

Use descriptive names.

Examples

attendance_date

start_date

end_date

promotion_date

Avoid

date

dt

---

## Time Columns

Examples

check_in_time

check_out_time

published_at

approved_at

---

# Enum Naming

Enum types use singular snake_case.

Examples

user_role

academic_year_status

teacher_assignment_role

attendance_status

fee_status

---

Enum values use uppercase.

Examples

ACTIVE

COMPLETED

PLANNED

CLASS_TEACHER

SUBJECT_TEACHER

PRESENT

ABSENT

---

# Constraint Naming

Constraints use explicit prefixes.

## Primary Key

```
pk_<table>
```

Example

```
pk_students
```

---

## Foreign Key

```
fk_<table>_<referenced_table>
```

Example

```
fk_students_users

fk_sections_class_offerings

fk_enrollments_students
```

---

## Unique Constraint

```
uq_<table>_<column>
```

Examples

```
uq_students_admission_number

uq_subjects_code

uq_classes_name
```

Composite constraints

```
uq_class_offerings_academic_year_class

uq_sections_class_offering_name
```

---

## Check Constraint

```
chk_<table>_<rule>
```

Examples

```
chk_sections_capacity_positive

chk_academic_year_dates

chk_teacher_assignment_subject_required
```

---

# Index Naming

Indexes begin with

```
idx_
```

Pattern

```
idx_<table>_<columns>
```

Examples

```
idx_students_user

idx_enrollments_student

idx_attendance_enrollment_date
```

---

Unique indexes

```
uidx_<table>_<columns>
```

Examples

```
uidx_academic_year_active

uidx_teacher_assignment_class_teacher
```

---

# Trigger Naming

Pattern

```
trg_<table>_<action>
```

Examples

```
trg_students_updated_at

trg_attendance_audit

trg_payments_after_insert
```

---

# Trigger Function Naming

Pattern

```
fn_<purpose>
```

Examples

```
fn_update_updated_at()

fn_generate_invoice()

fn_validate_enrollment()
```

---

# SQL Function Naming

Business functions

```
fn_<business_action>
```

Examples

```
fn_promote_student()

fn_calculate_grade()

fn_allocate_section()
```

Utility functions

```
util_<purpose>
```

Examples

```
util_slugify()

util_trim_whitespace()

util_generate_reference()
```

---

# Stored Procedure Naming

Pattern

```
sp_<action>
```

Examples

```
sp_close_academic_year()

sp_generate_report_cards()
```

---

# View Naming

Pattern

```
vw_<purpose>
```

Examples

```
vw_active_students

vw_teacher_workload

vw_fee_summary
```

---

# Materialized View Naming

Pattern

```
mv_<purpose>
```

Examples

```
mv_dashboard_metrics

mv_monthly_attendance
```

---

# Sequence Naming

If custom sequences are required

```
seq_<table>_<column>
```

Example

```
seq_invoice_number
```

---

# Migration Naming

Pattern

```
001_create_users.sql

002_create_students.sql

003_create_classes.sql

015_create_teacher_assignments.sql
```

Use verbs.

Examples

create

alter

drop

rename

seed

Never use vague names.

❌ update.sql

❌ fix.sql

❌ temp.sql

---

# Schema Naming

Schemas use singular nouns.

Examples

public

audit

reporting

analytics

Avoid abbreviations.

---

# Commenting Standard

Every table should include a comment explaining its business purpose.

Example

COMMENT ON TABLE enrollments IS
'Represents a student's membership in a section during a specific academic year.';

Columns with non-obvious business meaning should also be documented.

---

# Reserved Words

Avoid SQL reserved words.

Bad

user

group

order

table

Good

users

user_groups

purchase_orders

---

# Abbreviations

Avoid abbreviations unless universally understood.

Prefer

academic_year

Instead of

acad_yr

Prefer

attendance

Instead of

att

---

# Consistency Rules

The same business concept must have the same name everywhere.

Example

Student

students table

student_id foreign key

Student API

Student service

Never mix

student

learner

pupil

for the same concept.

---

# Naming Checklist

Before creating a new database object, verify:

- Is the name a business term?
- Is it lowercase?
- Does it use snake_case?
- Is it consistent with existing names?
- Does it avoid abbreviations?
- Does it describe the object's purpose?
- Would a new developer understand it immediately?

---

# Summary

Good naming is part of the architecture.

Names should communicate business meaning, remain consistent across the project, and make the database understandable without relying on external documentation.

# Appendix A — Canonical Business Vocabulary

This appendix defines the official business terminology used throughout the School ERP.

Every business concept has one canonical name.

The same terminology must be used consistently in:

- Database tables
- Columns
- APIs
- Edge Functions
- Documentation
- ADRs
- Frontend components
- Test cases

Alternative names should not be introduced unless they represent genuinely different business concepts.

---

| Business Concept | Canonical Name | Alternative Terms (Avoid) |
|------------------|----------------|----------------------------|
| School | school | institute, organization |
| User | user | account, login |
| Student | student | learner, pupil |
| Teacher | teacher | faculty, instructor |
| Parent | parent | guardian (unless legally distinct) |
| Academic Year | academic_year | session, term_year |
| Class | class | grade (unless used in regional terminology) |
| Class Offering | class_offering | class_instance, class_session |
| Section | section | division, classroom_group |
| Subject | subject | course |
| Subject Offering | subject_offering | curriculum_subject |
| Enrollment | enrollment | admission_record, registration |
| Promotion | promotion | advancement |
| Teacher Assignment | teacher_assignment | teacher_mapping |
| Attendance Record | attendance_record | attendance_entry |
| Assessment | assessment | examination, evaluation |
| Mark | mark | score, grade_value |
| Report Card | report_card | transcript |
| Fee Structure | fee_structure | fee_plan |
| Fee Record | fee_record | invoice |
| Payment | payment | transaction |
| Notification | notification | message |

---

## Naming Consistency

A concept should always have the same name across the entire project.

Example

Business

Student

↓

Database

students

↓

Foreign Key

student_id

↓

API

StudentController

↓

Edge Function

createStudent()

↓

Frontend

StudentForm

↓

Documentation

Student

Never mix terms like:

Student

Learner

Pupil

for the same concept.

Consistency improves readability, onboarding, and maintainability.

---

## Domain Vocabulary

Each bounded context owns its own vocabulary.

Academic

- Enrollment
- Promotion
- Section
- Subject Offering

Finance

- Fee Record
- Payment
- Receipt

Attendance

- Attendance Record
- Attendance Status

Communication

- Notification
- Template
- Delivery

Analytics

- Metric
- Insight
- Dashboard

Business terms should not be reused with different meanings in different domains.

# Appendix B — Naming Decision Matrix

The following matrix defines the official naming convention for every database object.

| Object Type | Convention | Example |
|-------------|------------|---------|
| Table | plural snake_case | students |
| Primary Key | id | id |
| Foreign Key | <entity>_id | student_id |
| Timestamp | created_at / updated_at | created_at |
| Boolean | is_<state> / has_<feature> | is_active |
| Date | <purpose>_date | attendance_date |
| Time | <purpose>_time | check_in_time |
| Enum Type | singular snake_case | user_role |
| Enum Value | UPPERCASE | ACTIVE |
| Primary Key Constraint | pk_<table> | pk_students |
| Foreign Key Constraint | fk_<table>_<referenced_table> | fk_students_users |
| Unique Constraint | uq_<table>_<columns> | uq_subjects_code |
| Check Constraint | chk_<table>_<rule> | chk_sections_capacity_positive |
| Index | idx_<table>_<columns> | idx_enrollments_student |
| Unique Index | uidx_<table>_<columns> | uidx_active_academic_year |
| Trigger | trg_<table>_<action> | trg_students_updated_at |
| Trigger Function | fn_<purpose> | fn_update_updated_at |
| Business Function | fn_<action> | fn_promote_student |
| Utility Function | util_<purpose> | util_generate_reference |
| View | vw_<purpose> | vw_active_students |
| Materialized View | mv_<purpose> | mv_dashboard_metrics |
| Sequence | seq_<table>_<column> | seq_invoice_number |
| Migration | <number>_<verb>_<object>.sql | 015_create_teacher_assignments.sql |

---

## Quick Rules

### Tables

✅ students

✅ teacher_assignments

❌ Student

❌ teacherAssignment

---

### Foreign Keys

Always reference the singular business entity.

✅ student_id

✅ teacher_id

✅ section_id

❌ students_id

❌ studentID

---

### Constraint Prefixes

| Prefix | Meaning |
|---------|---------|
| pk_ | Primary Key |
| fk_ | Foreign Key |
| uq_ | Unique Constraint |
| chk_ | Check Constraint |
| idx_ | Index |
| uidx_ | Unique Index |
| trg_ | Trigger |
| fn_ | Function |
| util_ | Utility Function |
| vw_ | View |
| mv_ | Materialized View |
| seq_ | Sequence |

---

## Decision Guide

When creating a new database object, use this checklist.

1. Is it a business concept?
2. Does it use the canonical business vocabulary?
3. Is it lowercase?
4. Does it use snake_case?
5. Is the object type using the correct prefix?
6. Would another developer be able to predict its name?
7. Is it consistent with the existing schema?

If any answer is "No", rename the object before committing the migration.

# Appendix C — Object Ownership Matrix

## Purpose

As the School ERP grows, determining where a new table or business concept belongs becomes increasingly important.

This matrix defines the ownership boundaries of each bounded context and serves as the authoritative reference when introducing new database objects.

Before creating a new table, developers should identify the business capability it supports and place it within the appropriate domain.

No business entity should belong to more than one domain.

---

# Domain Ownership Matrix

| Domain | Owns | Examples |
|--------|------|----------|
| **Identity** | Permanent identities and authentication | Schools, Users, Students, Teachers, Parents, Parent-Student Relationships |
| **Academic** | Academic structure and classroom organization | Classes, Subjects, Academic Years, Class Offerings, Sections, Subject Offerings, Teacher Assignments, Enrollments, Promotions |
| **Attendance** | Student attendance and presence tracking | Attendance Records, Attendance Policies, Attendance Sessions |
| **Assessment** | Academic evaluation and grading | Assessments, Exams, Marks, Grades, Report Cards |
| **Finance** | Financial operations | Fee Structures, Fee Records, Payments, Scholarships, Discounts, Receipts |
| **Communication** | Notifications and messaging | Notification Templates, Notification Deliveries, SMS Logs, Email Logs, WhatsApp Logs |
| **Library** | Library management | Books, Categories, Book Copies, Issues, Returns, Reservations |
| **Transport** | Student transportation | Vehicles, Routes, Stops, Driver Assignments, Transport Allocations |
| **Inventory** | School assets and stock | Assets, Inventory Items, Suppliers, Purchase Orders, Stock Transactions |
| **Hostel** | Residential management | Hostels, Rooms, Room Allocations, Mess Plans, Hostel Attendance |
| **Analytics** | Reporting and business intelligence | Dashboards, Metrics, Reports, Data Snapshots, AI Insights |
| **Audit** *(Future)* | Change history and compliance | Audit Logs, Entity History, Activity Logs |

---

# Ownership Rules

The following rules apply throughout the project.

### 1. Single Ownership

Every business entity belongs to exactly one domain.

Examples:

- Student → Identity
- Enrollment → Academic
- Attendance Record → Attendance
- Fee Record → Finance

Ownership must never be shared.

---

### 2. Cross-Domain References

Domains may reference entities owned by other domains but must never duplicate them.

Example:

Attendance references Enrollment.

Finance references Enrollment.

Assessment references Enrollment.

Communication references Enrollment.

None of these domains own the Enrollment entity.

---

### 3. Extend Existing Domains First

Before introducing a new domain, determine whether the business concept naturally belongs to an existing one.

Example:

Homework belongs to the Academic domain rather than creating a separate "Homework" domain.

---

### 4. Avoid Duplicate Concepts

Do not create multiple representations of the same business concept.

Incorrect:

```
students
learners
pupils
```

Correct:

```
students
```

All related modules should reference the same entity.

---

### 5. Stable Aggregate Roots

Operational entities should attach to existing aggregate roots whenever possible.

Examples:

```
Enrollment
    ↓
Attendance

Enrollment
    ↓
Fee Records

Enrollment
    ↓
Report Cards
```

Avoid introducing parallel hierarchies that model the same relationship differently.

---

# Decision Guide

When adding a new table, ask the following questions:

1. Which business capability does this table support?
2. Which bounded context owns that capability?
3. Does a similar entity already exist?
4. Which aggregate root should own this table?
5. Is this master data or operational data?
6. Will another domain only reference this entity, or should it own it?

If these questions cannot be answered clearly, revisit the domain model before writing the migration.

---

# Future Expansion

The ownership matrix is expected to evolve as new modules are introduced.

Possible future domains include:

- Admissions
- Learning Management System (LMS)
- Alumni
- Visitor Management
- Campus Security
- Medical Records
- Human Resources
- Payroll

New domains should only be introduced when the business capability cannot be naturally incorporated into an existing bounded context.

---

# Summary

The Object Ownership Matrix ensures that every business concept has a single, well-defined owner.

Clear ownership reduces duplication, prevents conflicting business rules, and allows each domain to evolve independently while maintaining a cohesive overall architecture.