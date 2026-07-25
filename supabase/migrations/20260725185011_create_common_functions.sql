-- ============================================================
-- Smart Fintech Solutions
-- Migration: 002_create_common_functions
-- Description:
-- Creates reusable PostgreSQL extensions, functions,
-- and triggers used throughout the application.
-- ============================================================

-- ============================================================
-- Extensions
-- ============================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ============================================================
-- Function: update_updated_at_column()
--
-- Automatically updates the updated_at column whenever
-- a row is modified.
-- ============================================================

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;