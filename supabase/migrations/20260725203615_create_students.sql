-- ============================================================================
-- Smart Fintech Solutions
-- Migration: 005_create_students
-- Description:
-- Creates the students table containing student-specific profile information.
-- Maintains a 1:1 relationship with users.
-- ============================================================================

CREATE TABLE students (
    -- Primary Key
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    -- User Relationship
    user_id UUID NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    -- Student Information
    admission_number TEXT NOT NULL,
    date_of_birth DATE NOT NULL,
    gender gender NOT NULL,
    blood_group TEXT,
    admission_date DATE NOT NULL,

    -- Audit Columns
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_students_user_id UNIQUE (user_id)
);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE UNIQUE INDEX idx_students_admission_number_unique
ON students (admission_number);

CREATE INDEX idx_students_gender
ON students (gender);

CREATE INDEX idx_students_admission_date
ON students (admission_date);

-- ============================================================================
-- Trigger
-- ============================================================================

CREATE TRIGGER trg_students_updated_at
BEFORE UPDATE ON students
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();