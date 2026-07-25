-- ============================================================================
-- Migration: 015_create_fee_components.sql
-- Module    : Finance
-- Purpose   : Create the master catalog of billable fee components.
--
-- This migration creates:
--   1. Finance ENUM types
--   2. fee_components master table
--
-- Dependencies:
--   - pgcrypto extension
--   - schools table
--   - update_updated_at_column() trigger function
--
-- ============================================================================
-- SECTION 1 : ENUM TYPES
-- ============================================================================

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_type
        WHERE typname = 'fee_component_category'
    ) THEN
        CREATE TYPE fee_component_category AS ENUM (
            'ACADEMIC',
            'TRANSPORT',
            'HOSTEL',
            'EXAMINATION',
            'ACTIVITY',
            'OPTIONAL',
            'PENALTY',
            'MISCELLANEOUS'
        );
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_type
        WHERE typname = 'fee_component_frequency'
    ) THEN
        CREATE TYPE fee_component_frequency AS ENUM (
            'ONE_TIME',
            'MONTHLY',
            'QUARTERLY',
            'HALF_YEARLY',
            'ANNUALLY',
            'PER_TERM'
        );
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_type
        WHERE typname = 'fee_refund_policy'
    ) THEN
        CREATE TYPE fee_refund_policy AS ENUM (
            'NON_REFUNDABLE',
            'FULLY_REFUNDABLE',
            'PARTIALLY_REFUNDABLE',
            'MANUAL'
        );
    END IF;
END $$;

-- ============================================================================
-- SECTION 2 : TABLE
-- ============================================================================

CREATE TABLE IF NOT EXISTS fee_components (

    -- Primary Key
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    -- Multi-tenant ownership
    school_id UUID NOT NULL,

    -- Business Identification
    code VARCHAR(50) NOT NULL,
    name VARCHAR(150) NOT NULL,

    -- Classification
    category fee_component_category NOT NULL,
    frequency fee_component_frequency NOT NULL,
    refund_policy fee_refund_policy NOT NULL
        DEFAULT 'NON_REFUNDABLE',

    -- Display Configuration
    display_order INTEGER NOT NULL DEFAULT 1,

    -- Description
    description TEXT,

    -- Accounting
    ledger_account_id UUID,

    -- Behaviour Flags
    is_system BOOLEAN NOT NULL DEFAULT FALSE,
    is_taxable BOOLEAN NOT NULL DEFAULT FALSE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    -- Audit
    deleted_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    --------------------------------------------------------------------------
    -- Constraints
    --------------------------------------------------------------------------

    CONSTRAINT fk_fee_components_school
        FOREIGN KEY (school_id)
        REFERENCES schools(id)
        ON DELETE RESTRICT,

    -- Forward reference.
    -- This FK will be added in the Ledger migration.
    -- ALTER TABLE fee_components
    -- ADD CONSTRAINT fk_fee_components_ledger_account
    -- FOREIGN KEY (ledger_account_id)
    -- REFERENCES ledger_accounts(id);

    CONSTRAINT chk_fee_components_display_order
        CHECK (display_order > 0),

    CONSTRAINT chk_fee_components_code_not_blank
        CHECK (length(btrim(code)) > 0),

    CONSTRAINT chk_fee_components_name_not_blank
        CHECK (length(btrim(name)) > 0),

    CONSTRAINT chk_fee_components_code_trimmed
        CHECK (code = btrim(code)),

    CONSTRAINT chk_fee_components_name_trimmed
        CHECK (name = btrim(name))
);
-- ============================================================================
-- SECTION 3 : UNIQUE INDEXES
-- ============================================================================

-- Case-insensitive uniqueness for component code within a school
CREATE UNIQUE INDEX idx_fee_components_school_code_unique
ON fee_components (
    school_id,
    LOWER(code)
);

-- Case-insensitive uniqueness for component name within a school
CREATE UNIQUE INDEX idx_fee_components_school_name_unique
ON fee_components (
    school_id,
    LOWER(name)
);

-- ============================================================================
-- SECTION 4 : PERFORMANCE INDEXES
-- ============================================================================

CREATE INDEX idx_fee_components_school
ON fee_components(school_id);

CREATE INDEX idx_fee_components_category
ON fee_components(category);

CREATE INDEX idx_fee_components_frequency
ON fee_components(frequency);

CREATE INDEX idx_fee_components_active
ON fee_components(is_active);

CREATE INDEX idx_fee_components_display_order
ON fee_components(display_order);

-- Helps all active-record queries
CREATE INDEX idx_fee_components_active_records
ON fee_components(school_id)
WHERE deleted_at IS NULL;

-- ============================================================================
-- SECTION 5 : UPDATED_AT TRIGGER
-- ============================================================================

CREATE TRIGGER trg_fee_components_updated_at
BEFORE UPDATE ON fee_components
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

-- ============================================================================
-- SECTION 6 : TABLE COMMENTS
-- ============================================================================

COMMENT ON TABLE fee_components IS
'Master catalogue of all billable fee components available within a school.';

COMMENT ON COLUMN fee_components.id IS
'Primary key.';

COMMENT ON COLUMN fee_components.school_id IS
'School that owns this fee component.';

COMMENT ON COLUMN fee_components.code IS
'Unique business code such as TUITION or TRANSPORT.';

COMMENT ON COLUMN fee_components.name IS
'Human-readable fee component name.';

COMMENT ON COLUMN fee_components.category IS
'Business classification of the fee component.';

COMMENT ON COLUMN fee_components.frequency IS
'Default billing frequency used when creating fee structures.';

COMMENT ON COLUMN fee_components.refund_policy IS
'Default refund policy applicable to this fee component.';

COMMENT ON COLUMN fee_components.display_order IS
'Controls ordering in reports and user interfaces.';

COMMENT ON COLUMN fee_components.description IS
'Optional description for administrators.';

COMMENT ON COLUMN fee_components.ledger_account_id IS
'Reference to the ledger account. Added in the accounting module.';

COMMENT ON COLUMN fee_components.is_system IS
'True if this component is system-defined and protected from deletion.';

COMMENT ON COLUMN fee_components.is_taxable IS
'Indicates whether taxes apply to this fee component.';

COMMENT ON COLUMN fee_components.is_active IS
'Controls whether the fee component can be used in new fee structures.';

COMMENT ON COLUMN fee_components.deleted_at IS
'Timestamp for soft deletion. NULL indicates an active record.';

COMMENT ON COLUMN fee_components.created_at IS
'Record creation timestamp.';

COMMENT ON COLUMN fee_components.updated_at IS
'Record last modification timestamp.';