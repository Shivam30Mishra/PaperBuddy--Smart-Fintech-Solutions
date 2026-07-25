# Database Schema

The database is divided into five major domains.

1. Organization
2. User Management
3. Academics
4. Finance
5. Health

Every table belongs to a school using:

school_id UUID

This enables complete multi-tenancy.

Primary Keys

- UUID
- gen_random_uuid()

Authentication

Supabase Auth

Authorization

Supabase Row Level Security