-- ============================================================
-- 037_contacts_extra_fields.sql — add city, industry, instagram,
--                                  offer columns to contacts
--
-- All columns are optional (nullable TEXT). No constraints or
-- indexes needed — these are display/segmentation fields only.
-- Idempotent: IF NOT EXISTS prevents errors on re-run.
-- ============================================================

ALTER TABLE contacts
  ADD COLUMN IF NOT EXISTS city      TEXT,
  ADD COLUMN IF NOT EXISTS industry  TEXT,
  ADD COLUMN IF NOT EXISTS instagram TEXT,
  ADD COLUMN IF NOT EXISTS offer     TEXT;
