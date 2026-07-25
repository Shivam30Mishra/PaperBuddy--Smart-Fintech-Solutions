-- ============================================================================
-- Migration: 012_create_class_offerings.sql
-- Description: Creates the class_offerings table to represent a class offered
--              during a specific academic year.
-- ============================================================================

CREATE TABLE class_offerings (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    academic_year_id UUID NOT NULL,

    class_id UUID NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_class_offerings_academic_year
        FOREIGN KEY (academic_year_id)
        REFERENCES academic_years(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_class_offerings_class
        FOREIGN KEY (class_id)
        REFERENCES classes(id)
        ON DELETE RESTRICT,

    CONSTRAINT uq_class_offerings_year_class
        UNIQUE (academic_year_id, class_id)
);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_class_offerings_academic_year
ON class_offerings (academic_year_id);

CREATE INDEX idx_class_offerings_class
ON class_offerings (class_id);

-- ============================================================================
-- Trigger
-- ============================================================================

CREATE TRIGGER trg_class_offerings_updated_at
BEFORE UPDATE ON class_offerings
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE class_offerings IS
'Represents a class offered during a specific academic year.';

COMMENT ON COLUMN class_offerings.academic_year_id IS
'References the academic year in which the class is offered.';

COMMENT ON COLUMN class_offerings.class_id IS
'References the class definition being offered.';