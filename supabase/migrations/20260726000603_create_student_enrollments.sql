BEGIN;

-- ============================================================
-- ENUM: enrollment_status
-- ============================================================

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_type
        WHERE typname = 'enrollment_status'
    ) THEN
        CREATE TYPE enrollment_status AS ENUM (
            'ACTIVE',
            'PROMOTED',
            'TRANSFERRED',
            'GRADUATED',
            'WITHDRAWN',
            'SUSPENDED'
        );
    END IF;
END
$$;

-- ============================================================
-- TABLE: student_enrollments
-- ============================================================

CREATE TABLE student_enrollments (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    school_id UUID NOT NULL,

    student_id UUID NOT NULL,

    academic_year_id UUID NOT NULL,

    class_offering_id UUID NOT NULL,

    section_id UUID NOT NULL,

    roll_number VARCHAR(30),

    enrollment_date DATE NOT NULL,

    status enrollment_status NOT NULL
        DEFAULT 'ACTIVE',

    remarks TEXT,

    created_at TIMESTAMPTZ NOT NULL
        DEFAULT now(),

    updated_at TIMESTAMPTZ NOT NULL
        DEFAULT now(),

    CONSTRAINT fk_student_enrollments_school
        FOREIGN KEY (school_id)
        REFERENCES schools(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_student_enrollments_student
        FOREIGN KEY (student_id)
        REFERENCES students(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_student_enrollments_academic_year
        FOREIGN KEY (academic_year_id)
        REFERENCES academic_years(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_student_enrollments_class_offering
        FOREIGN KEY (class_offering_id)
        REFERENCES class_offerings(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_student_enrollments_section
        FOREIGN KEY (section_id)
        REFERENCES sections(id)
        ON DELETE RESTRICT,

    CONSTRAINT uq_student_enrollment
        UNIQUE (
            student_id,
            academic_year_id
        )
);

-- ============================================================
-- UNIQUE ROLL NUMBER PER SECTION
-- ============================================================

CREATE UNIQUE INDEX uq_student_enrollments_section_roll
ON student_enrollments(section_id, roll_number)
WHERE roll_number IS NOT NULL;

-- ============================================================
-- INDEXES
-- ============================================================

CREATE INDEX idx_student_enrollments_school
ON student_enrollments(school_id);

CREATE INDEX idx_student_enrollments_student
ON student_enrollments(student_id);

CREATE INDEX idx_student_enrollments_academic_year
ON student_enrollments(academic_year_id);

CREATE INDEX idx_student_enrollments_class_offering
ON student_enrollments(class_offering_id);

CREATE INDEX idx_student_enrollments_section
ON student_enrollments(section_id);

CREATE INDEX idx_student_enrollments_status
ON student_enrollments(status);

-- ============================================================
-- UPDATED_AT TRIGGER
-- ============================================================

CREATE TRIGGER trg_student_enrollments_updated_at
BEFORE UPDATE
ON student_enrollments
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

-- ============================================================
-- COMMENTS
-- ============================================================

COMMENT ON TABLE student_enrollments IS
'Represents a student''s enrollment in a specific academic year.';

COMMENT ON COLUMN student_enrollments.roll_number IS
'Roll number unique within a section for an academic year.';

COMMENT ON COLUMN student_enrollments.status IS
'Current lifecycle state of the enrollment.';

COMMENT ON COLUMN student_enrollments.remarks IS
'Administrative remarks regarding the enrollment.';

COMMIT;