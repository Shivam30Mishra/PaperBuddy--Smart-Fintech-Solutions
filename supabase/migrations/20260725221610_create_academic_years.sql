-- ============================================================================
-- Migration: 011_create_academic_years.sql
-- Description: Creates the academic_years table to manage academic sessions
--              within a school.
-- ============================================================================

-- ============================================================================
-- Create Table
-- ============================================================================

CREATE TYPE academic_year_status AS ENUM (
    'PLANNED',
    'ACTIVE',
    'COMPLETED'
);

CREATE TABLE academic_years (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    school_id UUID NOT NULL,

    name TEXT NOT NULL,

    start_date DATE NOT NULL,

    end_date DATE NOT NULL,

    status academic_year_status NOT NULL DEFAULT 'PLANNED',

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_academic_years_school
        FOREIGN KEY (school_id)
        REFERENCES schools(id)
        ON DELETE RESTRICT,

    CONSTRAINT uq_academic_years_school_name
        UNIQUE (school_id, name),

    CONSTRAINT chk_academic_years_dates
        CHECK (start_date < end_date)
);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_academic_years_school
    ON academic_years (school_id);

CREATE UNIQUE INDEX uidx_academic_years_active
    ON academic_years (school_id)
    WHERE status = 'ACTIVE';

-- ============================================================================
-- Trigger
-- ============================================================================

CREATE TRIGGER trg_academic_years_updated_at
BEFORE UPDATE ON academic_years
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

-- ============================================================================
-- Comments
-- ============================================================================

COMMENT ON TABLE academic_years IS
'Represents an academic session for a school.';

COMMENT ON COLUMN academic_years.name IS
'Business label for the academic year (e.g. 2026-2027).';

COMMENT ON COLUMN academic_years.status IS
'Current lifecycle state of the academic year.';