-- ============================================================================
-- Smart Fintech Solutions
-- Migration: 008_create_parent_student
-- Description:
-- Creates the parent_student table to model the many-to-many relationship
-- between parents (guardians) and students. This table also stores
-- relationship-specific information such as guardian relationship,
-- contact priority, emergency contact status, and pickup authorization.
-- ============================================================================

CREATE TABLE parent_student (
    -- Primary Key
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    -- Relationships
    parent_id UUID NOT NULL
        REFERENCES parents(id)
        ON DELETE CASCADE,

    student_id UUID NOT NULL
        REFERENCES students(id)
        ON DELETE CASCADE,

    -- Relationship Information
    relationship parent_relationship NOT NULL,

    -- Contact Order
    contact_priority SMALLINT NOT NULL DEFAULT 1
        CHECK (contact_priority >= 1),

    -- Permissions
    is_emergency_contact BOOLEAN NOT NULL DEFAULT FALSE,
    can_pickup_student BOOLEAN NOT NULL DEFAULT FALSE,

    -- Audit Columns
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    -- Prevent duplicate guardian-student relationships
    CONSTRAINT uq_parent_student_relationship
        UNIQUE (parent_id, student_id),

    -- Ensure unique contact order for each student
    CONSTRAINT uq_parent_student_contact_priority
        UNIQUE (student_id, contact_priority)
);

-- ============================================================================
-- Indexes
-- ============================================================================

-- Find all guardians of a student
CREATE INDEX idx_parent_student_student_id
ON parent_student (student_id);

-- Find all students for a guardian
CREATE INDEX idx_parent_student_parent_id
ON parent_student (parent_id);

-- Find guardians by relationship type
CREATE INDEX idx_parent_student_relationship
ON parent_student (relationship);

-- ============================================================================
-- Trigger
-- ============================================================================

CREATE TRIGGER trg_parent_student_updated_at
BEFORE UPDATE ON parent_student
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();