-- The server does not read the database of another any more:
-- tools/from_canary.py converts it.
ALTER TABLE world
    DROP COLUMN data_imported_at,
    DROP COLUMN guilds_imported_at,
    DROP COLUMN houses_imported_at,
    DROP COLUMN market_imported_at;
