-- ============================================================================
-- Migration: 010_create_subjects.sql
-- Description: Creates the subjects master table
-- ============================================================================

CREATE TABLE subjects (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),

    school_id UUID NOT NULL REFERENCES schools(id) ON DELETE CASCADE,

    name TEXT NOT NULL,
    code TEXT,
    display_order INTEGER NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_subjects_school_name
        UNIQUE (school_id, name),

    CONSTRAINT uq_subjects_school_code
        UNIQUE (school_id, code),

    CONSTRAINT uq_subjects_school_display_order
        UNIQUE (school_id, display_order),

    CONSTRAINT chk_subjects_display_order
        CHECK (display_order > 0)
);

-- ============================================================================
-- Indexes
-- ============================================================================

-- Composite unique constraints automatically create indexes.
-- No additional indexes are required.

-- ============================================================================
-- Triggers
-- ============================================================================

CREATE TRIGGER trg_subjects_updated_at
BEFORE UPDATE ON subjects
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();