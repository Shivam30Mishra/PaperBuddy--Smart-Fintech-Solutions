-- ============================================================================
-- Smart Fintech Solutions
-- Migration: 007_create_parents
-- Description:
-- Creates the parents table containing guardian-specific profile information.
-- Maintains a 1:1 relationship with users.
-- ============================================================================

CREATE TABLE parents (
    -- Primary Key
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    -- User Relationship
    user_id UUID NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    -- Guardian Information
    occupation TEXT,
    organization_name TEXT,

    -- Audit Columns
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_parents_user_id UNIQUE (user_id)
);

-- ============================================================================
-- Indexes
-- ============================================================================

CREATE INDEX idx_parents_occupation
ON parents (occupation);

CREATE INDEX idx_parents_organization_name
ON parents (organization_name);

-- ============================================================================
-- Trigger
-- ============================================================================

CREATE TRIGGER trg_parents_updated_at
BEFORE UPDATE ON parents
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();