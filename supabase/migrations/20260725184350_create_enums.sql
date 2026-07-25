-- ============================================================
-- Smart Fintech Solutions
-- Migration: 001_create_enums
-- Description:
-- Defines reusable ENUM types used throughout the application.
-- ============================================================

-- ============================================================
-- User
-- ============================================================

CREATE TYPE user_role AS ENUM (
    'ADMIN',
    'TEACHER',
    'PARENT',
    'STUDENT'
);

CREATE TYPE user_status AS ENUM (
    'ACTIVE',
    'INACTIVE',
    'BLOCKED'
);

CREATE TYPE gender AS ENUM (
    'MALE',
    'FEMALE',
    'OTHER'
);

CREATE TYPE parent_relationship AS ENUM (
    'FATHER',
    'MOTHER',
    'GUARDIAN',
    'OTHER'
);

-- ============================================================
-- Attendance
-- ============================================================

CREATE TYPE attendance_status AS ENUM (
    'PRESENT',
    'ABSENT',
    'LATE',
    'LEAVE'
);

-- ============================================================
-- Finance
-- ============================================================

CREATE TYPE payment_status AS ENUM (
    'PENDING',
    'PARTIAL',
    'PAID',
    'FAILED',
    'REFUNDED',
    'OVERDUE'
);

CREATE TYPE payment_method AS ENUM (
    'UPI',
    'CARD',
    'NET_BANKING',
    'BANK_TRANSFER',
    'CASH'
);

CREATE TYPE fee_frequency AS ENUM (
    'ONE_TIME',
    'MONTHLY',
    'QUARTERLY',
    'HALF_YEARLY',
    'YEARLY'
);

-- ============================================================
-- Notifications
-- ============================================================

CREATE TYPE notification_channel AS ENUM (
    'WHATSAPP',
    'EMAIL',
    'SMS',
    'PUSH'
);

CREATE TYPE notification_status AS ENUM (
    'PENDING',
    'SENT',
    'DELIVERED',
    'READ',
    'FAILED'
);

-- ============================================================
-- AI Health Module
-- ============================================================

CREATE TYPE health_risk_level AS ENUM (
    'LOW',
    'MEDIUM',
    'HIGH',
    'CRITICAL'
);

CREATE TYPE ai_analysis_status AS ENUM (
    'PENDING',
    'PROCESSING',
    'COMPLETED',
    'FAILED'
);