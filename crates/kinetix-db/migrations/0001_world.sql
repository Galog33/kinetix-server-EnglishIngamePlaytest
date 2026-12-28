-- Each world has a database of its own. This single row tells whose it is, so
-- that a server never opens the database of another world.
CREATE TABLE world (
    single TINYINT UNSIGNED NOT NULL PRIMARY KEY DEFAULT 1,
    id INT UNSIGNED NOT NULL,
    CONSTRAINT world_single CHECK (single = 1)
) ENGINE = InnoDB;

-- One row per start of the server. Only the latest one may write, so a server
-- left running by mistake cannot overwrite what the new one saves.
CREATE TABLE server_runs (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    started_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    -- Number of the last save written. When the connection breaks at the end
    -- of one, it tells whether it was written, so that nothing is delivered
    -- twice.
    saves BIGINT UNSIGNED NOT NULL DEFAULT 0
) ENGINE = InnoDB;
