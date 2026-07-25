-- ============================================================================
-- Smart Fintech Solutions
-- Migration: 009_create_classes
-- Description:
-- Creates the classes table containing the academic levels offered by a school.
-- This is a master/reference table and does not store operational data.
-- ============================================================================

CREATE TABLE classes (
    -- Primary Key
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    -- School Relationship
    school_id UUID NOT NULL
        REFERENCES schools(id)
        ON DELETE CASCADE,

    -- Class Information
    name TEXT NOT NULL,
    code TEXT,
    display_order INTEGER NOT NULL,

    -- Audit Columns
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    -- Prevent duplicate class names within a school
    CONSTRAINT uq_classes_school_name
        UNIQUE (school_id, name),

    -- Ensure a unique academic progression within a school
    CONSTRAINT uq_classes_school_display_order
        UNIQUE (school_id, display_order)
);

-- ============================================================================
-- Indexes
-- ============================================================================

-- School lookup
CREATE INDEX idx_classes_school_id
ON classes (school_id);

-- Optional lookup by class code
CREATE INDEX idx_classes_code
ON classes (code);

-- ============================================================================
-- Trigger
-- ============================================================================

CREATE TRIGGER trg_classes_updated_at
BEFORE UPDATE ON classes
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();