# Database Philosophy

## Purpose

This document defines the architectural philosophy behind the School ERP database.

The database is not designed as a collection of tables.

It is designed as a representation of the school's business domain.

Every table, relationship, constraint, and migration exists to model a real-world business concept.

The objective is to build a database that remains understandable, maintainable, and extensible for many years.

---

# Core Philosophy

The database follows an architecture-first approach.

Development never begins by creating tables.

Instead, every feature follows this sequence.

Business Requirement

↓

Domain Analysis

↓

Architecture Design

↓

Architecture Decision Record (ADR)

↓

Database Schema

↓

Application Logic

↓

User Interface

The database is therefore an implementation of the architecture—not the architecture itself.

---

# Ubiquitous Language

The School ERP uses a common business vocabulary shared by developers, architects, testers, business analysts, and school administrators.

These terms have a single, precise meaning throughout the project and must not be interpreted differently in different modules.

| Term | Definition |
|------|------------|
| School | The organization that owns and operates the ERP. |
| User | A person who can authenticate into the system. |
| Student | The permanent identity of a learner. |
| Teacher | The permanent identity of a teaching staff member. |
| Parent | The permanent identity of a student's guardian. |
| Academic Year | The operational academic session within which school activities occur. |
| Class | A master definition of an academic grade (e.g. Class 10). |
| Class Offering | A class that is offered during a particular academic year. |
| Section | An operational classroom within a class offering where students study together. |
| Subject | A master definition of an academic subject (e.g. Mathematics). |
| Subject Offering | A subject included in the curriculum of a class offering. |
| Enrollment | A student's membership in a specific section during an academic year. |
| Teacher Assignment | The allocation of a teacher to a section and a defined teaching responsibility. |
| Promotion | The business event that transitions a student from one enrollment to another. |
| Attendance Record | A record of a student's presence or absence for a specific enrollment on a specific day. |
| Assessment | A measurable academic evaluation such as an exam, quiz, or assignment. |
| Mark | The score obtained by an enrolled student in an assessment. |
| Report Card | A summarized academic result generated from assessments for an enrollment. |
| Fee Structure | The definition of fees applicable to an academic context. |
| Fee Record | A financial obligation generated for a particular enrollment. |
| Payment | A financial transaction that settles one or more fee records. |

---

# Domain Invariants

Domain invariants describe business rules that must always remain true.

These rules are independent of technology and should be enforced through a combination of database constraints, application logic, and business workflows.

---

## Identity Domain

- Every Student references exactly one User.
- Every Teacher references exactly one User.
- Every Parent references exactly one User.
- A Parent may be associated with multiple Students.
- A Student may have multiple Parents or Guardians.

---

## Academic Year

- Every Academic Year belongs to exactly one School.
- Academic Year names are unique within a School.
- Only one Academic Year may be ACTIVE within a School at any point in time.
- An Academic Year must have a valid date range.

---

## Class

- Every Class belongs to exactly one School.
- Class names are unique within a School.
- Classes are master data and do not belong to an Academic Year.

---

## Subject

- Every Subject belongs to exactly one School.
- Subject names are unique within a School.
- Subjects are master data.

---

## Class Offering

- Every Class Offering belongs to exactly one Academic Year.
- Every Class Offering references exactly one Class.
- A Class may have at most one offering within an Academic Year.

---

## Section

- Every Section belongs to exactly one Class Offering.
- Section names are unique within a Class Offering.
- Sections represent operational classrooms.

---

## Subject Offering

- Every Subject Offering belongs to exactly one Class Offering.
- Every Subject Offering references exactly one Subject.
- Duplicate Subject Offerings are not permitted within a Class Offering.

---

## Teacher Assignment

- Every Teacher Assignment belongs to exactly one Section.
- Every Teacher Assignment references exactly one Teacher.
- Subject Teachers must reference a Subject Offering.
- Class Teachers must not reference a Subject Offering.
- A Section may have only one active Class Teacher.
- A Section may have only one active Subject Teacher for a Subject Offering.

---

## Enrollment

- Every Enrollment belongs to exactly one Section.
- Every Enrollment references exactly one Student.
- A Student may have many historical Enrollments.
- A Student may have only one active Enrollment within an Academic Year.
- Enrollments are immutable historical records.

---

## Attendance

- Attendance belongs to an Enrollment.
- Attendance is never attached directly to a Student.
- Attendance records cannot exist without an Enrollment.

---

## Assessment

- Marks belong to an Enrollment.
- Assessments belong to Subject Offerings.
- Report Cards are generated from Assessments.

---

## Finance

- Fee Records belong to Enrollments.
- Payments settle Fee Records.
- Financial history is immutable.

---

## Global Invariants

The following principles apply across the entire ERP.

- Every table has a single responsibility.
- Every operational entity belongs to exactly one aggregate root.
- Every operational entity has a defined lifecycle.
- Child entities never outlive their parents.
- Historical business events are append-only.
- Derived information should not be stored.
- Foreign keys should never duplicate navigable relationships.
- Architecture Decision Records (ADRs) are the source of truth for architectural decisions.

## Vocabulary Rules

The following conventions apply throughout the project.

- A Student is not an Enrollment.
- A Class is not a Class Offering.
- A Subject is not a Subject Offering.
- Attendance belongs to an Enrollment, not a Student.
- Teacher Assignments belong to Sections.
- Promotions create new Enrollments rather than modifying existing ones.

Every document, API, migration, database object, and source file should use these terms consistently.

# Design Principles

## 1. Model the Business Domain

Every table represents a business concept.

Examples:

- Student
- Teacher
- Parent
- Academic Year
- Class Offering
- Enrollment

Tables are never created simply because an application needs them.

The database models the school, not the software.

---

## 2. Single Responsibility

Every table answers exactly one business question.

Examples:

students

Who are the students?

classes

What classes exist?

subjects

What subjects exist?

academic_years

What academic sessions exist?

enrollments

Which student belongs to which section during a particular academic year?

If a table begins answering multiple questions, it should be decomposed.

---

## 3. Separate Master Data from Operational Data

Master data represents long-lived entities.

Examples:

- Schools
- Users
- Students
- Teachers
- Parents
- Classes
- Subjects

Operational data represents activities that occur during an academic year.

Examples:

- Class Offerings
- Sections
- Enrollments
- Teacher Assignments
- Attendance
- Marks
- Homework

Operational data should never become permanent identity.

---

## 4. Definition vs Execution

Many business concepts have two representations.

Definition

A permanent description.

Execution

A time-bound realization.

Examples:

Class
↓

Class Offering

Subject
↓

Subject Offering

Student
↓

Enrollment

The database explicitly models both.

---

## 5. Operational Identity

Permanent identity and operational identity are different.

Student

↓

Enrollment

Operational modules reference the enrollment rather than the student.

Examples:

Attendance

↓

Enrollment

Marks

↓

Enrollment

Fee Records

↓

Enrollment

This preserves historical context and avoids ambiguity across academic years.

---

## 6. Preserve Business History

Business events should never be overwritten.

Instead of modifying historical records, new records are created.

Examples:

A promoted student receives a new enrollment.

A new teacher assignment ends the previous assignment.

Historical data remains immutable.

This provides complete auditability and accurate reporting.

---

## 7. Normalize Before Optimizing

The database prioritizes correctness over convenience.

Duplicate information should not be stored.

Derived information should be calculated through relationships.

Example:

Attendance references Enrollment.

Enrollment references Section.

Section references Class Offering.

Class Offering references Academic Year.

The database therefore stores only one foreign key instead of several redundant ones.

---

## 8. Database-Enforced Integrity

Whenever practical, business rules are enforced by the database.

Examples include:

- Foreign keys
- Unique constraints
- Check constraints
- Partial unique indexes

Application code should not be the primary guardian of data integrity.

---

## 9. Aggregate Ownership

Every operational entity belongs to one parent aggregate.

Example:

Academic Year
↓

Class Offering
↓

Section
↓

Enrollment
↓

Attendance

Ownership must always be explicit.

---

## 10. Lifecycle Awareness

Every entity has a defined lifespan.

Permanent

- School
- Student
- Teacher
- Parent
- Subject
- Class

Annual

- Academic Year
- Class Offering
- Section
- Enrollment

Temporary

- Attendance
- Homework
- Marks
- Exams

A child entity must never outlive its parent.

---

# Engineering Principles

Database migrations are permanent historical records.

Existing migrations are never edited after they have been applied.

New changes are introduced through new migrations.

Every migration must have one clear responsibility.

---

# Architecture Decision Records

Major architectural decisions are documented as ADRs.

The database implementation must follow the accepted ADRs.

Architecture is never inferred from SQL alone.

---

# Long-Term Vision

The School ERP is expected to evolve into a complete enterprise platform.

Future modules include:

- Admissions
- Attendance
- Finance
- Transport
- Library
- Inventory
- Hostel
- Communication
- AI Analytics

The database architecture is designed so that these modules can be added without redesigning the existing schema.

---

# Guiding Principle

The database should describe how a school operates—not how the current application happens to work.

If the software changes but the business remains the same, the database design should continue to make sense.