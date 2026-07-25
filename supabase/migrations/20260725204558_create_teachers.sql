-- ============================================================================
-- Smart Fintech Solutions
-- Migration: 006_create_teachers
-- Description:
-- Creates the teachers table containing teacher-specific employment
-- information. Maintains a 1:1 relationship with users.
-- ============================================================================

CREATE TABLE teachers (
    -- Primary Key
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    -- User Relationship
    user_id UUID NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    -- Employment Information
    employee_id TEXT NOT NULL,
    joining_date DATE NOT NULL,
    qualification TEXT,
    specialization TEXT,
    designation TEXT,

    -- Audit Columns
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_teachers_user_id UNIQUE (user_id)
);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_teachers_employee_id
ON teachers (employee_id);

CREATE INDEX idx_teachers_joining_date
ON teachers (joining_date);

CREATE INDEX idx_teachers_specialization
ON teachers (specialization);

CREATE INDEX idx_teachers_designation
ON teachers (designation);

-- ============================================================================
-- Trigger
-- ============================================================================

CREATE TRIGGER trg_teachers_updated_at
BEFORE UPDATE ON teachers
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();