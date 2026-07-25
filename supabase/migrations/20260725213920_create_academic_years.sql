-- ============================================================================
-- Migration: 011_create_academic_years.sql
-- Description: Creates the academic_years master table
-- ============================================================================

CREATE TABLE academic_years (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    school_id UUID NOT NULL
        REFERENCES schools(id)
        ON DELETE CASCADE,

    name TEXT NOT NULL,

    start_date DATE NOT NULL,
    end_date DATE NOT NULL,

    status academic_year_status NOT NULL DEFAULT 'PLANNED',

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_academic_years_school_name
        UNIQUE (school_id, name),

    CONSTRAINT chk_academic_year_dates
        CHECK (start_date < end_date)
);

-- ============================================================================
-- Partial Unique Index
-- Ensures only one ACTIVE academic year exists per school
-- ============================================================================

CREATE UNIQUE INDEX uq_one_active_academic_year_per_school
ON academic_years (school_id)
WHERE status = 'ACTIVE';

-- ============================================================================
-- Trigger
-- ============================================================================

CREATE TRIGGER trg_academic_years_updated_at
BEFORE UPDATE ON academic_years
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();