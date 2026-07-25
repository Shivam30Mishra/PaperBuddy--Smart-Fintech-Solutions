-- ============================================================================
-- Migration: 013_create_sections.sql
-- Description: Creates the sections table to represent sections within a class
--              offering for an academic year.
-- ============================================================================

CREATE TABLE sections (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    class_offering_id UUID NOT NULL,

    name TEXT NOT NULL,

    capacity INTEGER NOT NULL,

    class_teacher_id UUID,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_sections_class_offering
        FOREIGN KEY (class_offering_id)
        REFERENCES class_offerings(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_sections_class_teacher
        FOREIGN KEY (class_teacher_id)
        REFERENCES teachers(id)
        ON DELETE SET NULL,

    CONSTRAINT uq_sections_class_offering_name
        UNIQUE (class_offering_id, name),

    CONSTRAINT chk_sections_capacity
        CHECK (capacity > 0)
);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_sections_class_offering
ON sections (class_offering_id);

CREATE INDEX idx_sections_class_teacher
ON sections (class_teacher_id);

-- ============================================================================
-- Trigger
-- ============================================================================

CREATE TRIGGER trg_sections_updated_at
BEFORE UPDATE ON sections
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE sections IS
'Represents a section within a class offering for a specific academic year.';

COMMENT ON COLUMN sections.name IS
'Business identifier of the section (e.g. A, B, C).';

COMMENT ON COLUMN sections.capacity IS
'Maximum number of students allowed in the section.';

COMMENT ON COLUMN sections.class_teacher_id IS
'Teacher assigned as the class teacher for the section.';