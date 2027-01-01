-- Preserve the applied guild migration and add automatic-promotion eligibility.
ALTER TABLE guild_members ADD COLUMN is_held TINYINT UNSIGNED NOT NULL DEFAULT 0 AFTER joined_at;
