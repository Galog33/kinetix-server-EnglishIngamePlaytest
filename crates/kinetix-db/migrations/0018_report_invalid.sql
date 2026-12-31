-- Whether staff found nothing wrong in what was reported.
ALTER TABLE reports ADD COLUMN is_invalid BOOLEAN NOT NULL DEFAULT FALSE AFTER handled_by_name;
