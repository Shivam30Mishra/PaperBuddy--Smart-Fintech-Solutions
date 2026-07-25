-- ============================================================================
-- Smart Fintech Solutions
-- Migration: 004_create_users
-- Description:
-- Creates the application users table.
-- Maintains a 1:1 relationship with auth.users and stores business-specific
-- profile information.
-- ============================================================================

CREATE TABLE users (
    -- Same UUID as auth.users
    id UUID PRIMARY KEY
        REFERENCES auth.users(id)
        ON DELETE CASCADE,

    -- Multi-tenancy
    school_id UUID NOT NULL
        REFERENCES schools(id)
        ON DELETE RESTRICT,

    -- Application Role
    role user_role NOT NULL,

    -- Basic Profile
    full_name TEXT NOT NULL,
    email TEXT NOT NULL,

    -- Contact Information
    phone TEXT,
    whatsapp_number TEXT,
    whatsapp_wa_id TEXT,

    -- Profile
    profile_image_url TEXT,

    -- Account Status
    status user_status NOT NULL DEFAULT 'ACTIVE',

    -- Audit Columns
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================================================
-- Indexes
-- ============================================================================

-- Foreign Key Index
CREATE INDEX idx_users_school_id
ON users (school_id);

-- Frequently Filtered Columns
CREATE INDEX idx_users_role
ON users (role);

CREATE INDEX idx_users_status
ON users (status);

CREATE INDEX idx_users_phone
ON users (phone);

-- ============================================================================
-- Unique Indexes
-- ============================================================================

-- Case-insensitive email uniqueness
CREATE UNIQUE INDEX idx_users_email_unique
ON users (LOWER(email));

-- Unique WhatsApp number (only when present)
CREATE UNIQUE INDEX idx_users_whatsapp_number_unique
ON users (whatsapp_number)
WHERE whatsapp_number IS NOT NULL;

-- Unique WhatsApp WA ID (only when present)
CREATE UNIQUE INDEX idx_users_whatsapp_wa_id_unique
ON users (whatsapp_wa_id)
WHERE whatsapp_wa_id IS NOT NULL;

-- ============================================================================
-- Trigger
-- ============================================================================

CREATE TRIGGER trg_users_updated_at
BEFORE UPDATE ON users
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();